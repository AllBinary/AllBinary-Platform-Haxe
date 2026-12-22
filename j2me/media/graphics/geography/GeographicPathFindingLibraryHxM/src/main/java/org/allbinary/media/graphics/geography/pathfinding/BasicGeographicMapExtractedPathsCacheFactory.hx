// Generated Code Do Not Modify
package org.allbinary.media.graphics.geography.pathfinding;

import org.allbinary.util.BasicArrayList;
import org.allbinary.logic.util.cache.BaseBasicArrayListCache;
import org.allbinary.util.BasicArrayListS;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class BasicGeographicMapExtractedPathsCacheFactory extends BaseBasicArrayListCache {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new BasicGeographicMapExtractedPathsCacheFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : BasicGeographicMapExtractedPathsCacheFactory;
    private static function get_instance() : BasicGeographicMapExtractedPathsCacheFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : BasicGeographicMapExtractedPathsCacheFactory
    #else
    private static final instance : BasicGeographicMapExtractedPathsCacheFactory = new BasicGeographicMapExtractedPathsCacheFactory()
    #end
    ;
    public static function getInstance() : BasicGeographicMapExtractedPathsCacheFactory {
        return BasicGeographicMapExtractedPathsCacheFactory.instance;
    }

    private var maxConcurrentPaths : Int = 0;
    private var maxPaths : Int = 0;
    public function new() {
        super();
    }

    public function init(maxConcurrentPaths : Int, maxPaths : Int) : Void {
        if (maxConcurrentPaths != this.maxConcurrentPaths) {
            {
                var index : Int = maxConcurrentPaths;
                while (index >= this.maxConcurrentPaths) {
                this.list.add(new BasicArrayListS(maxPaths));
                    index--;
                }
            }
            this.maxConcurrentPaths = maxConcurrentPaths;
        }
        this.maxPaths = maxPaths;
    }

    public function getPaths() : BasicArrayList {
        if (this.list.size() > 0) {
            return (cast this.list.removeAt(0) : BasicArrayList);
        } else {
            return new BasicArrayListS(this.maxPaths);
        }
    }

    public function release(list : BasicArrayList) : Void {
        {
            var index : Int = list.size() - 1;
            while (index >= 0) {
            BasicGeographicMapExtractedPathCacheFactory.getInstance().release((cast list.get(index) : BasicArrayList));
                index--;
            }
        }
        list.clear();
        this.list.add(list);
    }

}

