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
package org.allbinary.logic.communication.java.vm.stats;

import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.data.tables.TableMappingInterface;
import org.allbinary.logic.StdUtil;

class JvmStatisticsMapping extends JvmStatistics implements TableMappingInterface {
    public function new() {
        super();
    }

    public function toHashMap(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.toHashMap_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: toHashMap");
    }

    public function toHashMap_() : HashMap<Dynamic, Dynamic> {
        var hashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        hashMap.put(JvmStatisticsData.FREE_MEMORY_BYTES, this.getFreeMemoryBytesString());
        hashMap.put(JvmStatisticsData.FREE_MEMORY_KILOBYTES, this.getFreeMemoryKilobytesString());
        hashMap.put(JvmStatisticsData.FREE_MEMORY_MEGABYTES, this.getFreeMemoryMegabytesString());
        hashMap.put(JvmStatisticsData.MAX_MEMORY_BYTES, this.getMaxMemoryBytesString());
        hashMap.put(JvmStatisticsData.MAX_MEMORY_KILOBYTES, this.getMaxMemoryKilobytesString());
        hashMap.put(JvmStatisticsData.MAX_MEMORY_MEGABYTES, this.getMaxMemoryMegabytesString());
        hashMap.put(JvmStatisticsData.NUMBER_OF_THREADS, this.getNumberOfThreadsString());
        hashMap.put(JvmStatisticsData.TOTAL_MEMORY_BYTES, this.getTotalMemoryBytesString());
        hashMap.put(JvmStatisticsData.TOTAL_MEMORY_KILOBYTES, this.getTotalMemoryKilobytesString());
        hashMap.put(JvmStatisticsData.TOTAL_MEMORY_MEGABYTES, this.getTotalMemoryMegabytesString());
        return hashMap;
    }

    // throws Exception
    public function getKey() : Any {
        return JvmStatisticsData.NAME;
    }

    public function toVector(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.toVector_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: toVector");
    }

    // throws Exception
    public function toVector_() : BasicArrayList {
        var vector : BasicArrayList = new BasicArrayListD();
        vector.add(this.getFreeMemoryBytesString());
        vector.add(this.getFreeMemoryKilobytesString());
        vector.add(this.getFreeMemoryMegabytesString());
        vector.add(this.getMaxMemoryBytesString());
        vector.add(this.getMaxMemoryKilobytesString());
        vector.add(this.getMaxMemoryMegabytesString());
        vector.add(this.getNumberOfThreadsString());
        vector.add(this.getTotalMemoryBytesString());
        vector.add(this.getTotalMemoryKilobytesString());
        vector.add(this.getTotalMemoryMegabytesString());
        return vector;
    }

}

