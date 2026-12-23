/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
package org.allbinary.game.displayable.canvas;

import org.allbinary.graphics.form.item.ABCustomItem;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.form.FormTypeFactory;
import org.allbinary.graphics.form.ItemPaintableFactory;
import org.allbinary.graphics.form.ScrollCurrentSelectionForm;

class PreGameScrollSelectionForm extends ScrollCurrentSelectionForm {
    public function new(title : String, items : haxe.ds.Vector<ABCustomItem>, formPaintableFactory : ItemPaintableFactory, backgroundBasicColor : BasicColor, foregroundBasicColor : BasicColor) {
        super(title, items, formPaintableFactory, 0, 3, false, backgroundBasicColor, foregroundBasicColor);
    }

    public override function init(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], Rectangle))) {
            this.init_Rectangle(args[0]);
            return null;
        }
        return super.init(...args);
    }

    // throws Exception
    public function init_Rectangle(rectangle : Rectangle) : Void {
        super.init(rectangle, FormTypeFactory.getInstance().TEMP_HORIZONTAL_FORM);
    }

}

