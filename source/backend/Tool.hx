package backend;

enum abstract Tool(String) from String to String
{
	var brush = 'brush';
	var eraser = 'eraser';
	var camera_pan = 'camera_pan';

    public function toLowerCase()
        return this.toLowerCase();
}
