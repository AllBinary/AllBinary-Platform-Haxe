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
package views.admin.inventory;

import jre.util.HashMap;
import org.allbinary.business.user.commerce.inventory.item.BasicItemData;
import org.allbinary.business.user.commerce.money.MoneyException;
import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory;
import org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntity;
import org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntityFactory;
import org.allbinary.logic.communication.http.request.RequestParams;
import org.allbinary.logic.control.validate.ValidationComponentInterface;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringValidationUtil;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.w3c.dom.Document;
import org.w3c.dom.Node;

class EditValidationView extends InventoryItemView implements ValidationComponentInterface {
    private var id : String = null;
    public function new(transformInfoInterface : TransformInfoInterface) {
        super(transformInfoInterface, StringUtil.getInstance().EMPTY_STRING);
        this.getFormData();
    }

    // throws Exception
    public override function getFormData() : Void {
        var hashMap : HashMap<Dynamic, Dynamic> = new RequestParams(request).toHashMap();
        if (hashMap == null) {
            throw new jre.lang.JavaException("No Request Params Found");
        }
        this.id = (cast hashMap.get(basicItemData.ID) : String);
    }

    public function isValid(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.isValid_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: isValid");
    }

    // throws Exception
    public function isValid_() : Null<Bool> {
        if (this.id == null || !StringValidationUtil.getInstance().isNumber(this.id)) {
            return false;
        }
        this.itemInterface = InventoryEntityFactory.getInstance().getInventoryEntityInstance().getItem(this.id);
        if (this.itemInterface == null) {
            return false;
        }
        var downloadable : Int = jre.lang.Integer.parseInt(this.itemInterface.getDownloads());
        if (downloadable != 0) {
            var downloadItemsEntity : DownloadItemsEntity = DownloadItemsEntityFactory.getInstance().getDownloadItemsEntityInstance();
            this.downloadableItemVector = downloadItemsEntity.getForItem(this.itemInterface.getId());
        }
        return true;
    }

    public function toValidationInfoDoc() : Document {
        return null;
    }

    public function toValidationInfoNode(document : Document) : Node {
        return null;
    }

    public function validationInfo(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.validationInfo_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: validationInfo");
    }

    // throws MoneyException
    public function validationInfo_() : String {
        var stringBuffer : StringMaker = new StringMaker();
        if (this.id == null || !StringValidationUtil.getInstance().isNumber(this.id)) {
            stringBuffer.append("Id is not valid.<br />");
        }
        if (InventoryEntityFactory.getInstance().getInventoryEntityInstance().getItem(this.id) == null) {
            stringBuffer.append("Item does not exist.<br />");
        }
        return Std.string(stringBuffer);
    }

    // throws Exception
    public override function getTransformInfoInterface() : TransformInfoInterface {
        return super.getTransformInfoInterface();
    }

}

