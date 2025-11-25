#include "ace_medical_macros.hpp"
#include "function_macros.hpp"

params [
	"_patient"
];

if(GVAR(aceAfter_316)) exitWith {
	private _bleedingBodyParts = [];
	{
		private _isBleeding = _y findIf {
			_x params ["", "_amountOf", "_bleedingRate"];
			_amountOf > 0 && {_bleedingRate > 0}
		} != -1;

		if (_isBleeding) then {
			_bleedingBodyParts pushBack [_x];
		};
	} forEach GET_OPEN_WOUNDS(_patient);

	private _stitchableWounds = createHashMap;
	{
		if (!(_x in _bleedingBodyParts) && {_y isNotEqualTo []}) then {
			_stitchableWounds set [_x, _y];
		};
	} forEach GET_BANDAGED_WOUNDS(_patient);

	_stitchableWounds
};

[_patient] call ace_medical_treatment_fnc_getStitchableWounds