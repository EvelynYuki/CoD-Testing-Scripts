// INTENDED FOR USE ON T4SP/T5SP/T6ZM

init()
{
    if ( GetDvar( "print_zombie_health" ) == "" )
    {
        SetDvar( "print_zombie_health", "1" );
    }

    level.zombie_team = "axis";
    level thread attach_health_watchers();
    level thread print_zombie_health();
}

attach_health_watchers()
{
    while ( true )
    {
        wait 0.05;

        if ( !IsDefined( level.zombie_team ) )
        {
            continue;
        }

        zombies = GetAiSpeciesArray( level.zombie_team, "all" );
        for ( i = 0; i < zombies.size; i++ )
        {
            zombie = zombies[i];

            if ( !IsDefined( zombie.has_health_thread ) )
            {
                zombie thread health_watcher();
            }
        }
    }
}

health_watcher()
{
    self.has_health_thread = 1;
    last_health = self.health;

    while ( true )
    {
        wait 0.05;

        if ( self.health < last_health )
        {
            damage = last_health - self.health;
            last_health = self.health;

            if ( damage != 1 )
            {
                iPrintLnBold( "Damage: " + damage );
            }
        }
    }
}

print_zombie_health()
{
    while ( true )
    {
        wait 3;

        if ( GetDvar( "print_zombie_health" ) == "0" )
        {
            continue;
        }

        iPrintLn( "Zombie Health: " + level.zombie_health );
    }
}