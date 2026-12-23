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
package org.allbinary.logic.visual.dhtml.style.css.property;

import org.allbinary.data.tree.dom.DomNodeInterface;
import org.allbinary.string.CommonStrings;
import org.w3c.dom.Document;
import org.w3c.dom.Node;

class CssPropertyView implements DomNodeInterface {
    public var commonStrings : CommonStrings = CommonStrings.getInstance();
    private var cssProperty : CssProperty;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(CssPropertyView);
        if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "String" : (args[0] == null || Std.isOfType(args[0], String)))) {
            final name : String = args[0];
            this._newCssPropertyView0(name);
        }
        else if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "Node" : (args[0] == null || Std.isOfType(args[0], Node)))) {
            final node : Node = args[0];
            this._newCssPropertyView1(node);
        }
        else if (args.length == 1) {
            final cssProperty : CssProperty = args[0];
            this._newCssPropertyView2(cssProperty);
        }
    }

    private function _newCssPropertyView0(name : String) : Void {
        this.cssProperty = new CssProperty(name);
    }

    private function _newCssPropertyView1(node : Node) : Void {
        this.cssProperty = new CssProperty(node);
    }

    private function _newCssPropertyView2(cssProperty : CssProperty) : Void {
        this.cssProperty = cssProperty;
    }

    public function getProperty() : CssProperty {
        return this.cssProperty;
    }

    // throws Exception
    public function toXmlNode(document : Document) : Node {
        return this.cssProperty.toXmlNode(document);
    }

}

