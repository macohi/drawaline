package objects;

import backend.Constants;
import flixel.text.FlxText;

class DALText extends FlxText
{
	public function applyFormatViaData(data:TextFormatData)
	{
		setFormat(data.Font ?? Constants.FONT_MUSTICAPRO, data.Size ?? 12, data.Color ?? FlxColor.WHITE, data.Alignment ?? LEFT, data.BorderStyle,
			data.BorderColor, data.EmbeddedFont ?? true);
	}
}

typedef TextFormatData =
{
	?Font:String,
	?Size:Null<Int>,
	?Color:FlxColor,
	?Alignment:FlxTextAlign,
	?BorderStyle:FlxTextBorderStyle,
	?BorderColor:FlxColor,
	?EmbeddedFont:Null<Bool>,
}
