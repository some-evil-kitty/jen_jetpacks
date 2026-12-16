/*
 * Author: Jenna
 * Looks for nearby collidable objects and returns scaling for velocity to avoid them 
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Velocity <ARRAY>
 * 2: Collision safe zone (Optional) <NUMBER>
 *
 * Return Value:
 * Scaling factor in array, format [_lateral, _vertical]
 *
 * Example:
 * [_unit, velocity _unit] call jen_jetpacks_core_getCollisionScale
 *
 * Public: No
 */

#include "script_component.hpp"

 params ["_unit", "_velocity", ["_collisionSafeZone", 0.1]];

private _position = aimPos _unit;
private _lateralEndPoint = _position vectorAdd [_velocity#0 * 10,_velocity#1 * 10,0];

private _firstIntersectLateral = (lineIntersectsSurfaces [_position, _lateralEndPoint, _unit, objNull, true, 1, "GEOM"])#0#0;

private _lateralDistance = _position distance _firstIntersectLateral;
if (isNil "_firstIntersectLateral") then {
    _lateralDistance = 100;
};


private _position = _unit modelToWorldWorld (_unit selectionPosition "head");

private _verticalEndPoint = (_position vectorAdd [0,0,0.3]);
private _firstIntersectVertical = (lineIntersectsSurfaces [_position, _verticalEndPoint, _unit, objNull, true, 1, "GEOM"])#0#0;
private _verticalDistance = _position distance _firstIntersectVertical;
if (isNil "_firstIntersectVertical") then {
    _verticalDistance = 100;
};


 private _lateralFactor =  linearConversion [_collisionSafeZone * 10, (_collisionSafeZone), _lateralDistance, 1, 0.1, true];
 private _verticalFactor = linearConversion [_collisionSafeZone * 10, (_collisionSafeZone * GVAR(collisionVerticalSafeZoneCoef)), _verticalDistance, 1, 0.1, true];

[_lateralFactor, _verticalFactor]
