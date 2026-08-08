if (room == rm_menu)
{
    if (instance_exists(obj_player))
    {
        with (obj_player)
        {
            instance_destroy();
        }
    }
}