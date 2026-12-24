package com.jmgo.setting.diagnostics;

import android.content.ContentValues;
import android.database.sqlite.SQLiteDatabase;
import android.os.SystemClock;
import java.util.ArrayList;
import java.util.List;

/**
 * Writes the temperature history once a minute instead of every five seconds: one storage transaction for twelve rows.
 * Every call comes from the single history thread. A power cut loses the last minute at most.
 */
public final class HistoryBatch {
    private static final int ROWS=12, MOST=240;
    private static final long AGE=60000;
    private static final List<ContentValues> rows=new ArrayList<>();
    private static long since;
    private HistoryBatch() {}

    public static void add(SQLiteDatabase db,ContentValues row) {
        long now=SystemClock.elapsedRealtime();
        if (rows.isEmpty()) since=now;
        // The storage can refuse writes for a while. Keep twenty minutes, not more.
        if (rows.size()>=MOST) rows.remove(0);
        rows.add(row);
        if (rows.size()<ROWS && now-since<AGE) return;
        Stability.beat();
        flush(db);
    }

    /** Also called before the charts read the history. */
    public static void flush(SQLiteDatabase db) {
        if (rows.isEmpty()) return;
        db.beginTransaction();
        try {
            for (ContentValues row:rows) db.insertWithOnConflict("samples",null,row,SQLiteDatabase.CONFLICT_IGNORE);
            db.setTransactionSuccessful();
        } finally { db.endTransaction(); }
        rows.clear();
    }
}
