package backend;

import flixel.input.gamepad.FlxGamepadButton;
import flixel.input.gamepad.FlxGamepadInputID;
import flixel.input.gamepad.mappings.FlxGamepadMapping;
import flixel.input.keyboard.FlxKey;
#if mobile
import mobile.flixel.FlxButton;
import mobile.flixel.FlxHitbox;
import mobile.flixel.FlxVirtualPad;
#end

class Controls
{
	//Keeping same use cases on stuff for it to be easier to understand/use
	//I'd have removed it but this makes it a lot less annoying to use in my opinion

	//You do NOT have to create these variables/getters for adding new keys,
	//but you will instead have to use:
	//   controls.justPressed("ui_up")   instead of   controls.UI_UP

	//Dumb but easily usable code, or Smart but complicated? Your choice.
	//Also idk how to use macros they're weird as fuck lol

	// Pressed buttons (directions)
	public var UI_UP_P(get, never):Bool;
	public var UI_DOWN_P(get, never):Bool;
	public var UI_LEFT_P(get, never):Bool;
	public var UI_RIGHT_P(get, never):Bool;
	public var NOTE_UP_P(get, never):Bool;
	public var NOTE_DOWN_P(get, never):Bool;
	public var NOTE_LEFT_P(get, never):Bool;
	public var NOTE_RIGHT_P(get, never):Bool;
	private function get_UI_UP_P() return justPressed('ui_up');
	private function get_UI_DOWN_P() return justPressed('ui_down');
	private function get_UI_LEFT_P() return justPressed('ui_left');
	private function get_UI_RIGHT_P() return justPressed('ui_right');
	private function get_NOTE_UP_P() return justPressed('note_up');
	private function get_NOTE_DOWN_P() return justPressed('note_down');
	private function get_NOTE_LEFT_P() return justPressed('note_left');
	private function get_NOTE_RIGHT_P() return justPressed('note_right');

	// Held buttons (directions)
	public var UI_UP(get, never):Bool;
	public var UI_DOWN(get, never):Bool;
	public var UI_LEFT(get, never):Bool;
	public var UI_RIGHT(get, never):Bool;
	public var NOTE_UP(get, never):Bool;
	public var NOTE_DOWN(get, never):Bool;
	public var NOTE_LEFT(get, never):Bool;
	public var NOTE_RIGHT(get, never):Bool;
	private function get_UI_UP() return pressed('ui_up');
	private function get_UI_DOWN() return pressed('ui_down');
	private function get_UI_LEFT() return pressed('ui_left');
	private function get_UI_RIGHT() return pressed('ui_right');
	private function get_NOTE_UP() return pressed('note_up');
	private function get_NOTE_DOWN() return pressed('note_down');
	private function get_NOTE_LEFT() return pressed('note_left');
	private function get_NOTE_RIGHT() return pressed('note_right');

	// Released buttons (directions)
	public var UI_UP_R(get, never):Bool;
	public var UI_DOWN_R(get, never):Bool;
	public var UI_LEFT_R(get, never):Bool;
	public var UI_RIGHT_R(get, never):Bool;
	public var NOTE_UP_R(get, never):Bool;
	public var NOTE_DOWN_R(get, never):Bool;
	public var NOTE_LEFT_R(get, never):Bool;
	public var NOTE_RIGHT_R(get, never):Bool;
	private function get_UI_UP_R() return justReleased('ui_up');
	private function get_UI_DOWN_R() return justReleased('ui_down');
	private function get_UI_LEFT_R() return justReleased('ui_left');
	private function get_UI_RIGHT_R() return justReleased('ui_right');
	private function get_NOTE_UP_R() return justReleased('note_up');
	private function get_NOTE_DOWN_R() return justReleased('note_down');
	private function get_NOTE_LEFT_R() return justReleased('note_left');
	private function get_NOTE_RIGHT_R() return justReleased('note_right');

	// Pressed buttons (others)
	public var ACCEPT(get, never):Bool;
	public var BACK(get, never):Bool;
	public var PAUSE(get, never):Bool;
	public var RESET(get, never):Bool;
	private function get_ACCEPT() return justPressed('accept');
	private function get_BACK() return justPressed('back');
	private function get_PAUSE() return justPressed('pause');
	private function get_RESET() return justPressed('reset');

	//Gamepad & Keyboard stuff
	public var keyboardBinds:Map<String, Array<FlxKey>>;
	public var gamepadBinds:Map<String, Array<FlxGamepadInputID>>;
	public function justPressed(key:String)
	{
		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
		if(result) controllerMode = false;

		return result || _myGamepadJustPressed(gamepadBinds[key]) == true #if mobile || _mobileCheck(key, 0) #end;
	}

	public function pressed(key:String)
	{
		var result:Bool = (FlxG.keys.anyPressed(keyboardBinds[key]) == true);
		if(result) controllerMode = false;

		return result || _myGamepadPressed(gamepadBinds[key]) == true #if mobile || _mobileCheck(key, 1) #end;
	}

	public function justReleased(key:String)
	{
		var result:Bool = (FlxG.keys.anyJustReleased(keyboardBinds[key]) == true);
		if(result) controllerMode = false;

		return result || _myGamepadJustReleased(gamepadBinds[key]) == true #if mobile || _mobileCheck(key, 2) #end;
	}

	public var controllerMode:Bool = false;
	private function _myGamepadJustPressed(keys:Array<FlxGamepadInputID>):Bool
	{
		if(keys != null)
		{
			for (key in keys)
			{
				if (FlxG.gamepads.anyJustPressed(key) == true)
				{
					controllerMode = true;
					return true;
				}
			}
		}
		return false;
	}
	private function _myGamepadPressed(keys:Array<FlxGamepadInputID>):Bool
	{
		if(keys != null)
		{
			for (key in keys)
			{
				if (FlxG.gamepads.anyPressed(key) == true)
				{
					controllerMode = true;
					return true;
				}
			}
		}
		return false;
	}
	private function _myGamepadJustReleased(keys:Array<FlxGamepadInputID>):Bool
	{
		if(keys != null)
		{
			for (key in keys)
			{
				if (FlxG.gamepads.anyJustReleased(key) == true)
				{
					controllerMode = true;
					return true;
				}
			}
		}
		return false;
	}

	#if mobile
	// Botones tactiles: cada boton queda ligado a una accion ('note_up', 'accept', etc.)
	// y justPressed/pressed/justReleased los revisan junto con teclado y mando.
	public var trackedInputsUI:Array<MobileInput> = [];
	public var trackedInputsNOTES:Array<MobileInput> = [];
	public var mobileInputs:Array<MobileInput> = [];

	public function addButtonNOTES(key:String, button:FlxButton)
	{
		if (button == null) return;
		var input:MobileInput = new MobileInput(key, button);
		trackedInputsNOTES.push(input);
		mobileInputs.push(input);
	}

	public function addButtonUI(key:String, button:FlxButton)
	{
		if (button == null) return;
		var input:MobileInput = new MobileInput(key, button);
		trackedInputsUI.push(input);
		mobileInputs.push(input);
	}

	function _mobileCheck(key:String, state:Int):Bool
	{
		for (input in mobileInputs)
		{
			if (input.key != key || input.button == null || !input.button.exists) continue;

			var result:Bool = switch (state)
			{
				case 0: input.button.justPressed;
				case 1: input.button.pressed;
				default: input.button.justReleased;
			}
			if (result)
			{
				// PlayState solo procesa las notas con controllerMode activo
				controllerMode = true;
				return true;
			}
		}
		return false;
	}

	public function setHitBox(Hitbox:FlxHitbox)
	{
		addButtonNOTES('note_up', Hitbox.buttonUp);
		addButtonNOTES('note_down', Hitbox.buttonDown);
		addButtonNOTES('note_left', Hitbox.buttonLeft);
		addButtonNOTES('note_right', Hitbox.buttonRight);
	}

	public function setVirtualPadUI(VirtualPad:FlxVirtualPad, DPad:FlxDPadMode, Action:FlxActionMode)
	{
		_setVirtualPad(VirtualPad, DPad, Action, 'ui_', addButtonUI);
	}

	public function setVirtualPadNOTES(VirtualPad:FlxVirtualPad, DPad:FlxDPadMode, Action:FlxActionMode)
	{
		_setVirtualPad(VirtualPad, DPad, Action, 'note_', addButtonNOTES);
	}

	function _setVirtualPad(VirtualPad:FlxVirtualPad, DPad:FlxDPadMode, Action:FlxActionMode, prefix:String, addButton:(String, FlxButton) -> Void)
	{
		switch (DPad)
		{
			case UP_DOWN:
				addButton(prefix + 'up', VirtualPad.buttonUp);
				addButton(prefix + 'down', VirtualPad.buttonDown);
			case LEFT_RIGHT:
				addButton(prefix + 'left', VirtualPad.buttonLeft);
				addButton(prefix + 'right', VirtualPad.buttonRight);
			case UP_LEFT_RIGHT:
				addButton(prefix + 'up', VirtualPad.buttonUp);
				addButton(prefix + 'left', VirtualPad.buttonLeft);
				addButton(prefix + 'right', VirtualPad.buttonRight);
			case LEFT_FULL | RIGHT_FULL:
				addButton(prefix + 'up', VirtualPad.buttonUp);
				addButton(prefix + 'down', VirtualPad.buttonDown);
				addButton(prefix + 'left', VirtualPad.buttonLeft);
				addButton(prefix + 'right', VirtualPad.buttonRight);
			case BOTH_FULL:
				addButton(prefix + 'up', VirtualPad.buttonUp);
				addButton(prefix + 'down', VirtualPad.buttonDown);
				addButton(prefix + 'left', VirtualPad.buttonLeft);
				addButton(prefix + 'right', VirtualPad.buttonRight);
				addButton(prefix + 'up', VirtualPad.buttonUp2);
				addButton(prefix + 'down', VirtualPad.buttonDown2);
				addButton(prefix + 'left', VirtualPad.buttonLeft2);
				addButton(prefix + 'right', VirtualPad.buttonRight2);
			case NONE: // nada
		}

		switch (Action)
		{
			case A:
				addButton('accept', VirtualPad.buttonA);
			case B:
				addButton('back', VirtualPad.buttonB);
			case A_B | A_B_C | A_B_C_X | A_B_E | A_B_X_Y | A_B_C_X_Y | A_B_C_X_Y_Z | A_B_C_D_V_X_Y_Z:
				addButton('accept', VirtualPad.buttonA);
				addButton('back', VirtualPad.buttonB);
			case NONE: // nada
		}

		switch (Action)
		{
			case A_B_C_X | A_B_X_Y | A_B_C_X_Y | A_B_C_X_Y_Z | A_B_C_D_V_X_Y_Z:
				addButton('reset', VirtualPad.buttonX);
			default: // nada
		}
	}

	public function removeVirtualControlsInput(Tinputs:Array<MobileInput>)
	{
		for (input in Tinputs)
			mobileInputs.remove(input);
	}
	#end

	// IGNORE THESE
	public static var instance:Controls;
	public function new()
	{
		keyboardBinds = ClientPrefs.keyBinds;
		gamepadBinds = ClientPrefs.gamepadBinds;
	}
}

#if mobile
class MobileInput
{
	public var key:String;
	public var button:FlxButton;

	public function new(key:String, button:FlxButton)
	{
		this.key = key;
		this.button = button;
	}
}
#end
