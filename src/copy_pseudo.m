function copy_pseudo(hObject,eventdata,h)
% copy current objs to a new figure to edit or save as you wish.
global custom sitename
fid=figure;
set(fid,'position',[100 60 600 900],...
    'numbertitle','off',...
    'name','copied pic');
children=get(h.figure,'Children');
ax=findobj(children,'type','axes');
l1=copyobj(ax(1),fid);
l2=copyobj(ax(2),fid);
l3=copyobj(ax(3),fid);
pos2=get(ax(2),'Position');
pos2(1)=pos2(1)+0.08;
set(l2,'pos',pos2);
pos3=get(ax(3),'Position');
pos3(1)=pos3(1)+0.08;
set(l3,'pos',pos3);
title(sitename{custom.currentsite})
return


