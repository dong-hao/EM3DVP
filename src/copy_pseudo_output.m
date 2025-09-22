function copy_pseudo_output(hObject,eventdata,h,picname)
% copy current objs to a new figure to edit or save as you wish.
global custom sitename
fid=figure;
set(fid,'position',[100 60 800 600],...
    'numbertitle','off',...
    'name','copied pic',...
    'visible','off');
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
set(gcf,'PaperPositionMode','auto')% print whole paper...
print(gcf,'-dpng','-r96',picname);
print(gcf,'-depsc2','-r150',picname);
close(fid);
return

