// INTENDED FOR USE ON T4SP/T5SP/T6ZM

init()
{
    level.zombie_team = "axis";
    level thread attach_health_watchers();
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
                IPrintLnBold( "Damage: " + damage );
            }
        }
    }
}
