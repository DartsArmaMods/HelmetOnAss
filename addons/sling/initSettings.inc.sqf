[
    QGVAR(enabled), "CHECKBOX",
    [LSTRING(enabled_name), LSTRING(enabled_tooltip)],
    _category, true, true
] call CBA_fnc_addSetting;

[
    QGVAR(enableContextActions), "CHECKBOX",
    [LSTRING(enableContextActions_name), LSTRING(enableContextActions_tooltip)],
    _category, true, true
] call CBA_fnc_addSetting;

[
    QGVAR(slungItemsPosition), "LIST",
    [LSTRING(slungItemsPosition_name), LSTRING(slungItemsPosition_tooltip)],
    _category, [GVAR(positions), GVAR(positionNames), 1], 0, {
        [ace_player, _this] call FUNC(repositionSlungHolders);
    }
] call CBA_fnc_addSetting;

[
    QGVAR(trackHiddenItems), "CHECKBOX",
    [LSTRING(trackHiddenItems_name), LSTRING(trackHiddenItems_tooltip)],
    _category, false
] call CBA_fnc_addSetting;

[
    QGVAR(persistentToggleHide), "CHECKBOX",
    [LSTRING(persistentToggleHide_name), LSTRING(persistentToggleHide_tooltip)],
    _category, true
] call CBA_fnc_addSetting;

{
    _x params ["_action", ["_default", true]];
    private _name = localize format [LSTRING(%1_name), _action];
    [
        format [QGVAR(enableAction_%1), _action], "CHECKBOX",
        [_name, format [LLSTRING(aceActions_tooltip), _name]],
        _actionsCategory, _default
    ] call CBA_fnc_addSetting;
} forEach [
    "slingItems_helmet",
    "slingItems_helmetNVG",
    "slingItems_helmetFacewear",
    "slingItems_all",
    ["slingItems_nvg", false],
    ["slingItems_facewear", false],
    "unslingItems",
    "swapSlungItems",
    "hideSlungItems",
    "unhideSlungItems"
];
