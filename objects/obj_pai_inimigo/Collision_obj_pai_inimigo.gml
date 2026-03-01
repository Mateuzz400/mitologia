if other.mundo_pertencente != mundo_pertencente  or global.pausado exit

    var _force = 0.6;

    var _dir = point_direction(other.x, other.y, x, y);

    x += lengthdir_x(_force, _dir);
    y += lengthdir_y(_force, _dir);