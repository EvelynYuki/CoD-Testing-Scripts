// INTENDED FOR USE ON T5SP ONLY!

init()
{
	if ( GetDvar( "round" ) == "" )
	{
    	SetDvar( "round", "100" );
	}

    replaceFunc( getFunction( "maps/_zombiemode", "round_think" ), ::round_think_hook, -1 );
}

round_think_hook()
{
    level.round_number = Int( GetDvar( "round" ) );

	// retained logic
    if ( level.round_number > 1 )
    {
    	level.first_round = false;
    }

	// move speed and spawn delay
	level.zombie_move_speed = 1;
	level.zombie_vars["zombie_spawn_delay"] = 2;
	
	for ( i = 1; i < level.round_number; i++ )
	{
		if ( level.zombie_vars["zombie_spawn_delay"] > .08 )
		{
			level.zombie_vars["zombie_spawn_delay"] = level.zombie_vars["zombie_spawn_delay"] * .95;
		}			
		else if ( level.zombie_vars["zombie_spawn_delay"] < .08 )
		{
			level.zombie_vars["zombie_spawn_delay"] = .08;
		}

		level.zombie_move_speed = i * level.zombie_vars["zombie_move_speed_multiplier"];
	}

	func = getFunction( "maps/_zombiemode", "round_think" );
	disableDetourOnce( func );
	self [[ func ]]();
}