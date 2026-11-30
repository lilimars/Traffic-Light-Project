clc;
clear;
close all;

%% Random Traffic Data
vehicleCount = randi([5 30]);

if vehicleCount > 20
    greenDuration = 120;
else
    greenDuration = 60;
end

%% Create Figure
figure('Color','white');
axis([0 100 0 100]);
axis manual;
axis off;
hold on;

%% Draw Roads
rectangle('Position',[0 40 100 20],...
    'FaceColor',[0.3 0.3 0.3],...
    'EdgeColor','none');

rectangle('Position',[40 0 20 100],...
    'FaceColor',[0.3 0.3 0.3],...
    'EdgeColor','none');

%% Lane Markings
plot([0 100],[50 50],'w--','LineWidth',2);
plot([50 50],[0 100],'w--','LineWidth',2);

%% Traffic Lights
redLight = rectangle(...
    'Position',[62 62 4 4],...
    'Curvature',[1 1],...
    'FaceColor','red');

yellowLight = rectangle(...
    'Position',[62 57 4 4],...
    'Curvature',[1 1],...
    'FaceColor','black');

greenLight = rectangle(...
    'Position',[62 52 4 4],...
    'Curvature',[1 1],...
    'FaceColor','black');

%% Cars
car1 = rectangle(...
    'Position',[0 46 6 3],...
    'FaceColor','blue');

car2 = rectangle(...
    'Position',[-12 46 6 3],...
    'FaceColor','yellow');

car3 = rectangle(...
    'Position',[-24 46 6 3],...
    'FaceColor','cyan');

%% Pedestrian
pedestrian = rectangle(...
    'Position',[45 80 2 4],...
    'FaceColor','magenta');

%% Information Display
trafficText = text(2,95,...
    ['Vehicles Waiting: ',num2str(vehicleCount)],...
    'FontSize',12,...
    'FontWeight','bold');

adaptiveText = text(2,90,...
    ['Green Duration: ',num2str(greenDuration/10),' seconds'],...
    'FontSize',12,...
    'FontWeight','bold');

title('Traffic Light Management System Simulation');

%% Animation Loop
for t = 1:220

    % RED LIGHT PHASE
    if t < greenDuration

        set(redLight,'FaceColor','red');
        set(yellowLight,'FaceColor','black');
        set(greenLight,'FaceColor','black');

        x = min(t/2,30);

    % YELLOW LIGHT PHASE
    elseif t < greenDuration + 20

        set(redLight,'FaceColor','black');
        set(yellowLight,'FaceColor','yellow');
        set(greenLight,'FaceColor','black');

        x = 30;

    % GREEN LIGHT PHASE
    else

        set(redLight,'FaceColor','black');
        set(yellowLight,'FaceColor','black');
        set(greenLight,'FaceColor','green');

        x = 30 + (t - greenDuration - 20);

    end

    % Move Cars
    set(car1,'Position',[x 46 6 3]);
    set(car2,'Position',[x-12 46 6 3]);
    set(car3,'Position',[x-24 46 6 3]);

    % Pedestrian Crossing
    if t > 150

        py = 80 - (t - 150);

        if py > 20
            set(pedestrian,'Position',[45 py 2 4]);
        end

    end

    drawnow;
    pause(0.05);

end
