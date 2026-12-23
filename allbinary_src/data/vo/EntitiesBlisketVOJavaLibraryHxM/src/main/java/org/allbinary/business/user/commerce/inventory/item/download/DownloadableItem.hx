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
package org.allbinary.business.user.commerce.inventory.item.download;

import jre.util.Calendar;
import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.business.entry.EntryData;
import org.allbinary.business.user.commerce.inventory.item.BasicItemData;
import org.allbinary.data.generator.ProductIdGenerator;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringValidationUtil;
import org.allbinary.time.TimeUtil;

class DownloadableItem {
    private var id : String;
    private var basicItemId : String;
    private var enabled : String;
    private var system : String;
    private var platform : String;
    private var specialName : String;
    private var version : String;
    private var changes : String;
    private var licenseFile : String;
    private var file : String;
    private var size : Null<haxe.Int64>;
    private var validTime : Null<haxe.Int64>;
    private var retries : String;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(DownloadableItem);
        if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "String" : (args[0] == null || Std.isOfType(args[0], String)))) {
            final id : String = args[0];
            this._newDownloadableItem0(id);
        }
        else if (args.length == 1) {
            final hashMap : HashMap<Dynamic, Dynamic> = args[0];
            this._newDownloadableItem1(hashMap);
        }
    }

    private function _newDownloadableItem0(id : String) : Void {
        final EMPTY_STRING : String = StringUtil.getInstance().EMPTY_STRING;
        this.id = new ProductIdGenerator().getNext();
        this.basicItemId = id;
        this.enabled = EntryData.getInstance().YES;
        this.system = "Java";
        this.platform = "Android";
        this.specialName = EMPTY_STRING;
        this.version = EMPTY_STRING;
        this.changes = EMPTY_STRING;
        this.licenseFile = EMPTY_STRING;
        this.file = EMPTY_STRING;
        this.size = jre.lang.Long.valueOf(0);
        this.validTime = jre.lang.Long.valueOf(0);
        this.retries = EMPTY_STRING;
    }

    private function _newDownloadableItem1(hashMap : HashMap<Dynamic, Dynamic>) : Void {
        this.id = (cast hashMap.get(DownloadItemData.ID) : String);
        this.basicItemId = (cast hashMap.get(BasicItemData.getInstance().ID) : String);
        this.enabled = (cast hashMap.get(EntryData.getInstance().ENABLE) : String);
        this.system = (cast hashMap.get(DownloadItemData.SYSTEM) : String);
        this.platform = (cast hashMap.get(DownloadItemData.PLATFORM) : String);
        this.specialName = (cast hashMap.get(DownloadItemData.SPECIAL_NAME) : String);
        this.version = (cast hashMap.get(DownloadItemData.VERSION) : String);
        this.changes = (cast hashMap.get(DownloadItemData.CHANGES) : String);
        this.licenseFile = (cast hashMap.get(DownloadItemData.LICENSE_FILE) : String);
        this.file = (cast hashMap.get(DownloadItemData.FILE) : String);
        var value : String = (cast hashMap.get(DownloadItemData.SIZE) : String);
        if (!StringValidationUtil.getInstance().isEmpty(value)) {
            this.size = jre.lang.Long.valueOf(value);
        } else {
            this.size = 0;
        }
        var validTime : String = (cast hashMap.get(DownloadItemData.VALID_TIME) : String);
        if (!StringValidationUtil.getInstance().isEmpty(validTime)) {
            this.validTime = jre.lang.Long.valueOf(validTime);
        } else {
            var totalYears : String = (cast hashMap.get(DownloadItemData.VALID_TIME_YEARS) : String);
            var totalMonths : String = (cast hashMap.get(DownloadItemData.VALID_TIME_MONTHS) : String);
            var totalDays : String = (cast hashMap.get(DownloadItemData.VALID_TIME_DAYS) : String);
            var totalHours : String = (cast hashMap.get(DownloadItemData.VALID_TIME_HOURS) : String);
            var totalMinutes : String = (cast hashMap.get(DownloadItemData.VALID_TIME_MINUTES) : String);
            var totalSeconds : String = (cast hashMap.get(DownloadItemData.VALID_TIME_SECONDS) : String);
            var totalTime : haxe.Int64 = TimeUtil.getInstance().getTotalTime(totalYears, totalMonths, totalDays, totalHours, totalMinutes, totalSeconds);
            this.validTime = totalTime;
        }
        this.retries = (cast hashMap.get(DownloadItemData.RETRIES) : String);
    }

    public function toVector() : BasicArrayList {
        var calendar : Calendar = Calendar.getInstance();
        var time : String = Std.string(calendar.getTimeInMillis());
        var values : BasicArrayList = new BasicArrayListD();
        values.add(getId());
        values.add(this.basicItemId);
        values.add(this.enabled);
        values.add(this.getSpecialName());
        values.add(this.getVersion());
        values.add(this.getChanges());
        values.add(this.getSystem());
        values.add(this.getPlatform());
        values.add(this.getLicenseFile());
        values.add(this.getFile());
        values.add(Std.string(this.getSize()));
        values.add(Std.string(this.getValidTime()));
        values.add(this.getRetries());
        values.add(time);
        values.add(time);
        return values;
    }

    public function toHashMap() : HashMap<Dynamic, Dynamic> {
        var values : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        values.put(DownloadItemData.ID, this.getId());
        values.put(BasicItemData.getInstance().ID, this.basicItemId);
        values.put(EntryData.getInstance().ENABLE, this.enabled);
        values.put(DownloadItemData.SYSTEM, this.getSystem());
        values.put(DownloadItemData.PLATFORM, this.getPlatform());
        values.put(DownloadItemData.SPECIAL_NAME, this.getSpecialName());
        values.put(DownloadItemData.VERSION, this.getVersion());
        values.put(DownloadItemData.CHANGES, this.getChanges());
        values.put(DownloadItemData.LICENSE_FILE, this.getLicenseFile());
        values.put(DownloadItemData.FILE, this.getFile());
        values.put(DownloadItemData.SIZE, Std.string(this.getSize()));
        values.put(DownloadItemData.VALID_TIME, Std.string(this.getValidTime()));
        values.put(DownloadItemData.RETRIES, this.getRetries());
        var calendar : Calendar = Calendar.getInstance();
        var time : String = jre.lang.JavaString.fromAny(Std.string(calendar.getTimeInMillis()));
        values.put(EntryData.getInstance().LASTMODIFIED, time);
        return values;
    }

    public function getId() : String {
        return this.id;
    }

    public function getSystem() : String {
        return this.system;
    }

    public function getPlatform() : String {
        return this.platform;
    }

    public function getSpecialName() : String {
        return this.specialName;
    }

    public function getVersion() : String {
        return this.version;
    }

    public function getChanges() : String {
        return this.changes;
    }

    public function getLicenseFile() : String {
        return this.licenseFile;
    }

    public function getFile() : String {
        return this.file;
    }

    public function getSize() : Null<haxe.Int64> {
        return this.size;
    }

    public function getValidTime() : Null<haxe.Int64> {
        return this.validTime;
    }

    public function getRetries() : String {
        return this.retries;
    }

}

