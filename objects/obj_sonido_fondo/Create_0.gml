// Si ya viene sonando de la sala anterior, sigue sin empezar de nuevo ni encimarse
if (!audio_is_playing(snd_fondo)) audio_play_sound(snd_fondo, 7, true);
