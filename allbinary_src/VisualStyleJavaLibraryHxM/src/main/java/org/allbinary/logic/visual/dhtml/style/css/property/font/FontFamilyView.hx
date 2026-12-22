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
package org.allbinary.logic.visual.dhtml.style.css.property.font;

import org.allbinary.logic.visual.dhtml.style.css.property.CssProperty;
import org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyView;
import org.w3c.dom.Node;

class FontFamilyView extends CssPropertyView {
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(FontFamilyView);
        if (args.length == 0) {
            super(new CssProperty(FontFamilyData.getInstance().VALUE));
            this._newFontFamilyView0();
        }
        else if (args.length == 1) {
            final node : Node = args[0];
            super(new CssProperty(node));
            this._newFontFamilyView1(node);
        }
    }

    private function _newFontFamilyView0() : Void {
    }

    private function _newFontFamilyView1(node : Node) : Void {
    }

}

