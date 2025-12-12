classdef gula < handle
   
    properties
        xpos
        ypos
        xspeed
        yspeed
        col
        grav
        setrv
        fric
    end

    methods
        function obj = gula()
            obj.xpos = 2;
            obj.ypos = 2;
            obj.xspeed = 10;
            obj.yspeed = 10;
            obj.col = 'b';
            obj.grav = 0.3;
            obj.setrv = 0.16;
            obj.fric = 0.012;
        end

        function ballin(obj)
            
            while true
                plot(obj.xpos,obj.ypos,obj.col,Marker="o",MarkerFaceColor="auto",LineWidth=8)
         
                obj.xpos = obj.xpos + obj.xspeed;
                obj.ypos = obj.ypos + obj.yspeed;
               
                xlim ([0,100]);
                ylim ([0,100]);

                if obj.xspeed > 0 
                    obj.xspeed = obj.xspeed - obj.fric;
                end
                if obj.yspeed > 0
                    obj.yspeed = obj.yspeed - obj.fric;
                end
                
                if obj.ypos > 0
                    obj.yspeed = obj.yspeed - obj.grav;
                end
                if obj.ypos < 0.2 
                    if obj.xspeed>2*obj.fric
                        obj.xspeed = obj.xspeed - (2*obj.fric);
                    end
                    if obj.xspeed<2*obj.fric
                        obj.xspeed = obj.xspeed + (2*obj.fric);
                    end
                end

                if obj.xpos > 100
                    obj.xpos = 100;
                    obj.xspeed = (obj.xspeed*-1) + obj.setrv;
                elseif obj.xpos < 0
                    obj.xpos =0;
                    obj.xspeed = (obj.xspeed*-1) - obj.setrv;
                end

                if obj.ypos > 100
                    obj.ypos = 100; 
                    obj.yspeed = (obj.yspeed*-1) + obj.setrv - obj.grav;
                elseif obj.ypos < 0
                    obj.ypos = 0;
                    obj.yspeed = (obj.yspeed*-1) - obj.setrv - obj.grav;
                end 
                pause(.002)
            end
        end
    end
end