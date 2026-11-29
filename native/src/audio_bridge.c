/*
 * Hidden bridge from Rust's audio registry to raylib's raudio/miniaudio.
 *
 * Sounds are read from the Android AssetManager (the APK ships
 * assets/sound/**) or from a normal filesystem path on host-like Android
 * environments. Nothing here is exported: the archive is compiled with
 * -fvisibility=hidden so libmegacraftpe keeps its original ten symbols.
 */
#include <android/asset_manager.h>
#include <raylib.h>

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define MEGACRAFT_MAX_SOUNDS 512

typedef struct {
    int used;
    Sound sound;
} MegacraftSoundSlot;

static MegacraftSoundSlot megacraft_sounds[MEGACRAFT_MAX_SOUNDS];
static AAssetManager *megacraft_asset_manager = 0;

void megacraft_audio_set_asset_manager(AAssetManager *manager) {
    megacraft_asset_manager = manager;
}

static int megacraft_read_asset(const char *path, unsigned char **out, int *size) {
    if (megacraft_asset_manager != 0) {
        AAsset *asset = AAssetManager_open(megacraft_asset_manager, path, AASSET_MODE_BUFFER);
        if (asset != 0) {
            long long length = AAsset_getLength64(asset);
            const void *buffer = AAsset_getBuffer(asset);
            if (length > 0 && length <= 0x7fffffffLL && buffer != 0) {
                unsigned char *copy = (unsigned char *)malloc((size_t)length);
                if (copy != 0) {
                    memcpy(copy, buffer, (size_t)length);
                    *out = copy;
                    *size = (int)length;
                    AAsset_close(asset);
                    return 1;
                }
            }
            AAsset_close(asset);
        }
    }

    FILE *file = fopen(path, "rb");
    if (file == 0) {
        return 0;
    }
    if (fseek(file, 0, SEEK_END) != 0) {
        fclose(file);
        return 0;
    }
    long length = ftell(file);
    if (length <= 0 || fseek(file, 0, SEEK_SET) != 0) {
        fclose(file);
        return 0;
    }
    unsigned char *copy = (unsigned char *)malloc((size_t)length);
    if (copy == 0) {
        fclose(file);
        return 0;
    }
    size_t read = fread(copy, 1, (size_t)length, file);
    fclose(file);
    if (read != (size_t)length) {
        free(copy);
        return 0;
    }
    *out = copy;
    *size = (int)length;
    return 1;
}

static int megacraft_load_wave(const char *path, Wave *wave) {
    char sound_path[512];
    char asset_path[512];
    const char *candidates[4];
    int count = 0;

    candidates[count++] = path;
    if (strncmp(path, "assets/", 7) == 0) {
        candidates[count++] = path + 7;
    } else {
        snprintf(asset_path, sizeof(asset_path), "assets/%s", path);
        candidates[count++] = asset_path;
    }
    if (strncmp(path, "sound/", 6) != 0) {
        snprintf(sound_path, sizeof(sound_path), "sound/%s", path);
        candidates[count++] = sound_path;
    }

    for (int i = 0; i < count; ++i) {
        unsigned char *data = 0;
        int size = 0;
        if (!megacraft_read_asset(candidates[i], &data, &size)) {
            continue;
        }
        const char *extension = strrchr(candidates[i], '.');
        if (extension == 0) {
            extension = ".wav";
        }
        *wave = LoadWaveFromMemory(extension, data, size);
        free(data);
        if (IsWaveValid(*wave)) {
            return 1;
        }
        UnloadWave(*wave);
    }
    return 0;
}

int megacraft_audio_init(void) {
    if (!IsAudioDeviceReady()) {
        InitAudioDevice();
    }
    return IsAudioDeviceReady() ? 1 : 0;
}

int megacraft_audio_load(int index, const char *path) {
    if (index < 0 || index >= MEGACRAFT_MAX_SOUNDS || path == 0) {
        return 0;
    }
    MegacraftSoundSlot *slot = &megacraft_sounds[index];
    if (slot->used) {
        StopSound(slot->sound);
        UnloadSound(slot->sound);
        memset(slot, 0, sizeof(*slot));
    }

    Wave wave;
    if (!megacraft_load_wave(path, &wave)) {
        return 0;
    }
    Sound sound = LoadSoundFromWave(wave);
    UnloadWave(wave);
    if (!IsSoundValid(sound)) {
        return 0;
    }
    slot->sound = sound;
    slot->used = 1;
    return 1;
}

void megacraft_audio_play(int index, float volume, float pitch, float pan) {
    if (index < 0 || index >= MEGACRAFT_MAX_SOUNDS) {
        return;
    }
    MegacraftSoundSlot *slot = &megacraft_sounds[index];
    if (!slot->used || !IsSoundValid(slot->sound)) {
        return;
    }
    SetSoundVolume(slot->sound, volume);
    SetSoundPitch(slot->sound, pitch);
    SetSoundPan(slot->sound, pan);
    PlaySound(slot->sound);
}

void megacraft_audio_stop(int index) {
    if (index < 0 || index >= MEGACRAFT_MAX_SOUNDS) {
        return;
    }
    MegacraftSoundSlot *slot = &megacraft_sounds[index];
    if (slot->used && IsSoundValid(slot->sound)) {
        StopSound(slot->sound);
    }
}

void megacraft_audio_close(void) {
    for (int i = 0; i < MEGACRAFT_MAX_SOUNDS; ++i) {
        MegacraftSoundSlot *slot = &megacraft_sounds[i];
        if (slot->used) {
            StopSound(slot->sound);
            UnloadSound(slot->sound);
            memset(slot, 0, sizeof(*slot));
        }
    }
    if (IsAudioDeviceReady()) {
        CloseAudioDevice();
    }
}

int megacraft_audio_read_file(const char *path, unsigned char **out, int *size) {
    if (path == 0 || out == 0 || size == 0) {
        return 0;
    }
    return megacraft_read_asset(path, out, size);
}

void megacraft_audio_free_file(unsigned char *data) {
    free(data);
}
