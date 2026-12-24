/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
package org.allbinary.game.layer.unit;

import org.allbinary.game.layer.resources.BasicGameResources;
import org.allbinary.game.layer.resources.GameGraphicsResourceUtil;
import org.allbinary.AndroidUtil;
import org.allbinary.game.configuration.feature.GraphicsFeatureFactory;
import org.allbinary.logic.string.StringUtil;

class UnitGameResources extends BasicGameResources {
    public var NAME : String;
    public var RESOURCE_ICON_ANIMATION : String;
    public var RESOURCE_ICON_BUILD : String;
    public var RESOURCE_ICON : String;
    public function new() {
        super();
        this.NAME = StringUtil.getInstance().EMPTY_STRING;
        this.RESOURCE_ICON_ANIMATION = StringUtil.getInstance().EMPTY_STRING;
        this.RESOURCE_ICON_BUILD = StringUtil.getInstance().EMPTY_STRING;
        this.RESOURCE_ICON = StringUtil.getInstance().EMPTY_STRING;
    }

    private static final ICON : String = "_icon";
    private static final BUILD : String = "_build";
    private static final DESTROY : String = "_destroy";
    private static final ICON_BUILD : String = "_icon" + jre.lang.JavaField.text(UnitGameResources.BUILD);
    private final ICON_SIZE : String = "_64_by_64.png";
    // throws Exception
    public override function append(ROOT : String, sizeString : String) : Void {
        super.append(ROOT, sizeString);
        var string : String = GameGraphicsResourceUtil.getInstance().getName();
        BasicGameResources.stringBuffer.delete(0, jre.lang.JavaString.length(BasicGameResources.stringBuffer));
        BasicGameResources.stringBuffer.append(ROOT);
        BasicGameResources.stringBuffer.append(UnitGameResources.DESTROY);
        BasicGameResources.stringBuffer.append(string);
        BasicGameResources.stringBuffer.append(sizeString);
        this.RESOURCE_DESTROY = Std.string(BasicGameResources.stringBuffer);
        BasicGameResources.stringBuffer.delete(0, jre.lang.JavaString.length(BasicGameResources.stringBuffer));
        BasicGameResources.stringBuffer.append(UnitGameResources.ICON);
        BasicGameResources.stringBuffer.append(ROOT);
        this.RESOURCE_ICON_ANIMATION = Std.string(BasicGameResources.stringBuffer);
        BasicGameResources.stringBuffer.delete(0, jre.lang.JavaString.length(BasicGameResources.stringBuffer));
        BasicGameResources.stringBuffer.append(ROOT);
        BasicGameResources.stringBuffer.append(UnitGameResources.ICON);
        BasicGameResources.stringBuffer.append(string);
        BasicGameResources.stringBuffer.append(this.ICON_SIZE);
        this.RESOURCE_ICON = Std.string(BasicGameResources.stringBuffer);
        BasicGameResources.stringBuffer.delete(0, jre.lang.JavaString.length(BasicGameResources.stringBuffer));
        BasicGameResources.stringBuffer.append(ROOT);
        BasicGameResources.stringBuffer.append(UnitGameResources.ICON_BUILD);
        BasicGameResources.stringBuffer.append(string);
        BasicGameResources.stringBuffer.append(this.ICON_SIZE);
        this.RESOURCE_ICON_BUILD = Std.string(BasicGameResources.stringBuffer);
    }

    // throws Exception
    public override function getString() : String {
        if (AndroidUtil.isAndroid()) {
            return GameGraphicsResourceUtil.getInstance().getStringForFeature(GraphicsFeatureFactory.getInstance().SPRITE_QUARTER_ROTATION_GRAPHICS);
        } else {
            return super.getString();
        }
    }

}

