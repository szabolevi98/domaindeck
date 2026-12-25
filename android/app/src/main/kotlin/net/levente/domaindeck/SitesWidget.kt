package net.levente.domaindeck

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetProvider
import org.json.JSONArray
import org.json.JSONObject

/** The watched sites on the home screen, in words made ready by home_widget.dart. */
class SitesWidget : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences,
    ) {
        val rows = JSONArray(widgetData.getString("rows", null) ?: "[]")
        val views = RemoteViews(context.packageName, R.layout.sites_widget)
        views.removeAllViews(R.id.rows)
        for (i in 0 until rows.length()) {
            views.addView(R.id.rows, row(context, rows.getJSONObject(i)))
        }
        val empty = rows.length() == 0
        views.setViewVisibility(R.id.empty, if (empty) View.VISIBLE else View.GONE)
        widgetData.getString("empty", null)?.let { views.setTextViewText(R.id.empty, it) }
        views.setOnClickPendingIntent(
            android.R.id.background,
            HomeWidgetLaunchIntent.getActivity(context, MainActivity::class.java),
        )
        appWidgetIds.forEach { appWidgetManager.updateAppWidget(it, views) }
    }

    private fun row(context: Context, site: JSONObject): RemoteViews {
        val grade = site.getString("grade")
        val up = site.getBoolean("up")
        val (color, tint) = when {
            !up || grade == "E" || grade == "F" -> R.color.widget_bad to R.drawable.widget_bad
            grade == "C" || grade == "D" -> R.color.widget_warn to R.drawable.widget_warn
            else -> R.color.widget_ok to R.drawable.widget_ok
        }
        return RemoteViews(context.packageName, R.layout.sites_widget_row).apply {
            setTextViewText(R.id.grade, grade)
            setTextColor(R.id.grade, context.getColor(color))
            setInt(R.id.grade, "setBackgroundResource", tint)
            setTextViewText(R.id.name, site.getString("name"))
            setTextViewText(R.id.detail, site.getString("detail"))
            if (!up) setTextColor(R.id.detail, context.getColor(R.color.widget_bad))
        }
    }
}
