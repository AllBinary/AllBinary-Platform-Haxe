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
package org.allbinary.logic.visual.transform.data;

import org.allbinary.data.tree.dom.document.DomDocumentHelper;
import org.allbinary.data.tree.dom.document.XmlDocumentHelper;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonStrings;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class TransformDocument implements TransformDocumentInterface {
    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private var baseNode : Node = null;
    private var document : Document = null;
    public function new() {
        try {
            this.document = DomDocumentHelper.create();
            var allbinaryNode : Node = this.document.createElement("allbinary");
            this.baseNode = allbinaryNode;
            this.document.appendChild(this.baseNode);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil.putF(this.log(), this, this.commonStrings.CONSTRUCTOR);
            }
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
            throw e;
        }
    }

    public function getBaseNode() : Node {
        return this.baseNode;
    }

    public function getDoc() : Document {
        return this.document;
    }

    // throws Exception
    public function log() : String {
        var stringBuffer : StringMaker = new StringMaker();
        if (this.baseNode != null) {
            stringBuffer.append("BaseNode: ");
            stringBuffer.append(this.baseNode.getNodeName());
        } else {
            stringBuffer.append("Log-Error: BaseNode is Null");
        }
        stringBuffer.append("\nDocument: ");
        stringBuffer.append(XmlDocumentHelper.toString(this.document));
        return Std.string(stringBuffer);
    }

}

