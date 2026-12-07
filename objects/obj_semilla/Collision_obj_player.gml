// Aplicar daño si el jugador no es invulnerable
// Inmunidad temporal de 45 fotogramas para evitar pérdidas múltiples de vida
other.recibir_danio(15, 45); // 15 de daño; la inmunidad evita que una ráfaga pegue varias veces seguidas

// Destruir la semilla al chocar
instance_destroy();