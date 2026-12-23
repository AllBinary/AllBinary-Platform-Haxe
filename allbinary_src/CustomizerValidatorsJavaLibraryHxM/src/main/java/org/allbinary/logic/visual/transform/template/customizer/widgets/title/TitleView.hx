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
package org.allbinary.logic.visual.transform.template.customizer.widgets.title;

import jre.util.HashMap;
import org.allbinary.data.tree.dom.DomData;
import org.allbinary.data.tree.dom.DomNodeHelper;
import org.allbinary.data.tree.dom.DomNodeInterface;
import org.allbinary.data.tree.dom.DomSearchHelper;
import org.allbinary.data.tree.dom.ModDomHelper;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringValidationUtil;
import org.allbinary.string.CommonStrings;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class TitleView implements DomNodeInterface {
    public var logUtil : LogUtil = LogUtil.getInstance();
    public var commonStrings : CommonStrings = CommonStrings.getInstance();
    private var title : String;
    private static final NAME : String = "None";
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(TitleView);
        if (args.length == 0) {
            this._newTitleView0();
        }
        else if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "Node" : (args[0] == null || Std.isOfType(args[0], Node)))) {
            final node : Node = args[0];
            this._newTitleView1(node);
        }
        else if (args.length == 1) {
            final hashMap : HashMap<Dynamic, Dynamic> = args[0];
            this._newTitleView2(hashMap);
        }
    }

    private function _newTitleView0() : Void {
        this.title = TitleView.NAME;
    }

    private function _newTitleView1(node : Node) : Void {
        var titleTextNode : Node = DomSearchHelper.getNode(TitleData.getInstance().TEXT, node.getChildNodes());
        var valueNode : Node = DomSearchHelper.getNode(DomData.VALUE, titleTextNode.getChildNodes());
        this.title = DomNodeHelper.getTextNodeValue(valueNode);
        if (StringValidationUtil.getInstance().isEmpty(this.title)) {
            this.title = TitleView.NAME;
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil.putF("Title: " + this.getTitle(), this, "Consructor()");
        }
    }

    private function _newTitleView2(hashMap : HashMap<Dynamic, Dynamic>) : Void {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil.putF("HashMap: " + Std.string(hashMap), this, this.commonStrings.CONSTRUCTOR);
        }
        this.getFormData(hashMap);
    }

    public function getTitle() : String {
        return this.title;
    }

    public function getFormData(hashMap : HashMap<Dynamic, Dynamic>) : Void {
        this.title = (cast hashMap.get(TitleData.getInstance().TEXT) : String);
        if (StringValidationUtil.getInstance().isEmpty(this.title)) {
            this.title = TitleView.NAME;
        }
    }

    public function toHashMap() : HashMap<Dynamic, Dynamic> {
        var hashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        hashMap.put(TitleData.getInstance().TEXT, this.getTitle());
        return hashMap;
    }

    // throws Exception
    public function toXmlNode(document : Document) : Node {
        var hashMap : HashMap<Dynamic, Dynamic> = this.toHashMap();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil.putF("TitleView HashMap: " + Std.string(hashMap), this, "toXmlNode()");
        }
        return ModDomHelper.createNameValueNodes(document, TitleData.getInstance().NAME, hashMap);
    }

}

