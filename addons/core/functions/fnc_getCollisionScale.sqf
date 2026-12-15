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

 params ["_unit", "_velocity", ["_collisionSafeZone", 0.1]];

private _position = aimPos _unit;
private _lateralEndPoint = _position vectorAdd [_velocity#0,_velocity#1,0];

private _firstIntersectLateral = (lineIntersectsSurfaces [_position, _lateralEndPoint, _unit, objNull, 1, 1, "GEOM"])#0;
private _lateralDistance = _position distance _firstIntersectLateral;

private _position = _unit selectionPosition "head";

private _verticalEndPoint = (_position vectorAdd [0,0,5]);
private _firstIntersectVertical = (lineIntersectsSurfaces [_position, _verticalEndPoint, _unit, objNull, 1, 1, "GEOM"])#0;
private _verticalDistance = _position distance _firstIntersectLateral;

 private _lateralFactor =  linearConversion [_collisionSafeZone, _collisionSafeZone * 2, _lateralDistance, -0.1, 1];
 private _verticalFactor = linearConversion [_collisionSafeZone, _collisionSafeZone * 2, _verticalDistance, -0.1, 1];

[_lateralFactor, _verticalFactor]