cd(fileparts(mfilename('fullpath')));
state = 'menu';
while ~strcmp(state,'quit')
  switch state
    case 'menu',       state = menu_utama();
    case 'registrasi', state = Registrasi();
    case 'status',     state = Status();
    case 'database',   state = Database();
    otherwise,         state = 'quit';
  end
end
disp('Program selesai.');
