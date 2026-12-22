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
package org.allbinary.logic.visual.dhtml.style;

import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.data.tree.dom.DomSearchHelper;
import org.allbinary.data.tree.dom.document.XmlDocumentHelper;
import org.allbinary.logic.communication.http.request.NameSpaceRequestParamData;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.visual.dhtml.style.css.CssElementData;
import org.allbinary.logic.visual.dhtml.style.css.CssElementsValidationFactory;
import org.allbinary.string.CommonStrings;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class StylesValidationFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new StylesValidationFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : StylesValidationFactory;
    private static function get_instance() : StylesValidationFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : StylesValidationFactory
    #else
    private static final instance : StylesValidationFactory = new StylesValidationFactory()
    #end
    ;
    public static function getInstance(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return StylesValidationFactory.getInstance_();
        }
        if (args.length == 1) {
            return StylesValidationFactory.getInstance_HashMap(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getInstance");
    }

    public static function getInstance_() : StylesValidationFactory {
        return StylesValidationFactory.instance;
    }

    public function new() {
    }

    // throws Exception
    public function getInstanceFor(document : Document) : BasicArrayList {
        final commonStrings : CommonStrings = CommonStrings.getInstance();
        var nodeList : NodeList = document.getElementsByTagName(StylesData.getInstance().NAME);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil.putF("Style Present: " + XmlDocumentHelper.toString(document), this, commonStrings.GET_INSTANCE);
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil.putF("Styles Present: " + nodeList.getLength(), this, commonStrings.GET_INSTANCE);
        }
        for (index in 0...nodeList.getLength()) {
            var stylesNode : Node = nodeList.item(index);
            var styleNodeList : BasicArrayList = DomSearchHelper.getAllNodes(StyleData.getInstance().NAME, stylesNode.getChildNodes());
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil.putF("Number Of Style Nodes Present: " + styleNodeList.size(), this, commonStrings.GET_INSTANCE);
            }
            for (styleNodesIndex in 0...styleNodeList.size()) {
                var styleNode : Node = (cast styleNodeList.get(styleNodesIndex) : Node);
                var cssElementStyleNodeList : BasicArrayList = DomSearchHelper.getAllNodes(CssElementData.getInstance().NAME, styleNode.getChildNodes());
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                    this.logUtil.putF("Number Of Element Nodes Present: " + cssElementStyleNodeList.size(), this, commonStrings.GET_INSTANCE);
                }
                return CssElementsValidationFactory.getInstance(cssElementStyleNodeList);
            }
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil.putF("No Style Present", this, commonStrings.GET_INSTANCE);
        }
        return new BasicArrayListD();
    }

    // throws Exception
    public static function getInstance_HashMap(hashMap : HashMap<Dynamic, Dynamic>) : BasicArrayList {
        var stylesDocument : Document = (cast hashMap.get(NameSpaceRequestParamData.DOCUMENT) : Document);
        return StylesValidationFactory.getInstance().getInstanceFor(stylesDocument);
    }

}

