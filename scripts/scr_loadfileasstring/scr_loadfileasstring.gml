function scr_loadfileasstring(filename){
	var file_buffer = buffer_load(filename);
	var s = buffer_read(file_buffer, buffer_string);
	buffer_delete(file_buffer)
	return s
}