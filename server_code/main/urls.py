# coding:utf-8
__author__ = "ila"

import os
from django.urls import path
from main import schema_v
from dj2 import views
# from dj2.settings import dbName as schemaName

# url规则列表
urlpatterns = [
]
# main app的路径
mainDir = os.path.join(os.getcwd(), "main")

# 过滤文件的列表
excludeList = [
    "schema_v.py",
]

# 循环当前目录下的py文件

view_tuple = set()
for i in os.listdir(mainDir):
    if i not in excludeList and i[-5:] == "_v.py":
        viewName = i[:-3]  # 去掉.py后缀字符串
        view_tuple.add("from main import {}".format(viewName))

# 组合成import字符串
import_str = '\n'.join(view_tuple)
# print(import_str)
exec(import_str)

urlpatterns.extend(
    [
        path(r'config/default',eval("Config_v.config_default")),
        path(r'config/page',eval("Config_v.config_page")),
        path(r'config/autoSort',eval("Config_v.config_autoSort")),
        path(r'config/autoSort2',eval("Config_v.config_autoSort2")),
        path(r'config/save',eval("Config_v.config_save")),
        path(r'config/add',eval("Config_v.config_add")),
        path(r'config/default',eval("Config_v.config_default")),
        path(r'config/update',eval("Config_v.config_update")),
        path(r'config/delete',eval("Config_v.config_delete")),
        path(r'config/importExcel',eval("Config_v.config_importExcel")),
        path(r'config/sendemail',eval("Config_v.config_sendemail")),
        path(r'config/thumbsup/<id_>',eval("Config_v.config_thumbsup")),
        path(r'config/info/<id_>',eval("Config_v.config_info")),
        path(r'config/detail/<id_>',eval("Config_v.config_detail")),
        path(r'config/vote/<id_>',eval("Config_v.config_vote")),

        path(r'config/lists',eval("Config_v.config_lists")),
        path(r'config/query',eval("Config_v.config_query")),

        path(r'config/list',eval("Config_v.config_list")),

        path(r'menu/default',eval("Menu_v.menu_default")),
        path(r'menu/page',eval("Menu_v.menu_page")),
        path(r'menu/autoSort',eval("Menu_v.menu_autoSort")),
        path(r'menu/autoSort2',eval("Menu_v.menu_autoSort2")),
        path(r'menu/save',eval("Menu_v.menu_save")),
        path(r'menu/add',eval("Menu_v.menu_add")),
        path(r'menu/default',eval("Menu_v.menu_default")),
        path(r'menu/update',eval("Menu_v.menu_update")),
        path(r'menu/delete',eval("Menu_v.menu_delete")),
        path(r'menu/importExcel',eval("Menu_v.menu_importExcel")),
        path(r'menu/sendemail',eval("Menu_v.menu_sendemail")),
        path(r'menu/thumbsup/<id_>',eval("Menu_v.menu_thumbsup")),
        path(r'menu/info/<id_>',eval("Menu_v.menu_info")),
        path(r'menu/detail/<id_>',eval("Menu_v.menu_detail")),
        path(r'menu/vote/<id_>',eval("Menu_v.menu_vote")),

        path(r'menu/lists',eval("Menu_v.menu_lists")),
        path(r'menu/query',eval("Menu_v.menu_query")),

        path(r'menu/list',eval("Menu_v.menu_list")),

        path(r'users/register',eval("Users_v.users_register")),
        path(r'users/login',eval("Users_v.users_login")),
        path(r'users/resetPass',eval("Users_v.users_resetPass")),
        path(r'users/session',eval("Users_v.users_session")),
        path(r'users/default',eval("Users_v.users_default")),
        path(r'users/page',eval("Users_v.users_page")),
        path(r'users/autoSort',eval("Users_v.users_autoSort")),
        path(r'users/autoSort2',eval("Users_v.users_autoSort2")),
        path(r'users/save',eval("Users_v.users_save")),
        path(r'users/add',eval("Users_v.users_add")),
        path(r'users/default',eval("Users_v.users_default")),
        path(r'users/update',eval("Users_v.users_update")),
        path(r'users/delete',eval("Users_v.users_delete")),
        path(r'users/importExcel',eval("Users_v.users_importExcel")),
        path(r'users/sendemail',eval("Users_v.users_sendemail")),
        path(r'users/thumbsup/<id_>',eval("Users_v.users_thumbsup")),
        path(r'users/info/<id_>',eval("Users_v.users_info")),
        path(r'users/detail/<id_>',eval("Users_v.users_detail")),
        path(r'users/vote/<id_>',eval("Users_v.users_vote")),

        path(r'users/lists',eval("Users_v.users_lists")),
        path(r'users/query',eval("Users_v.users_query")),

        path(r'users/list',eval("Users_v.users_list")),

        path(r'syslog/default',eval("Syslog_v.syslog_default")),
        path(r'syslog/page',eval("Syslog_v.syslog_page")),
        path(r'syslog/autoSort',eval("Syslog_v.syslog_autoSort")),
        path(r'syslog/autoSort2',eval("Syslog_v.syslog_autoSort2")),
        path(r'syslog/save',eval("Syslog_v.syslog_save")),
        path(r'syslog/add',eval("Syslog_v.syslog_add")),
        path(r'syslog/default',eval("Syslog_v.syslog_default")),
        path(r'syslog/update',eval("Syslog_v.syslog_update")),
        path(r'syslog/delete',eval("Syslog_v.syslog_delete")),
        path(r'syslog/importExcel',eval("Syslog_v.syslog_importExcel")),
        path(r'syslog/sendemail',eval("Syslog_v.syslog_sendemail")),
        path(r'syslog/thumbsup/<id_>',eval("Syslog_v.syslog_thumbsup")),
        path(r'syslog/info/<id_>',eval("Syslog_v.syslog_info")),
        path(r'syslog/detail/<id_>',eval("Syslog_v.syslog_detail")),
        path(r'syslog/vote/<id_>',eval("Syslog_v.syslog_vote")),

        path(r'syslog/lists',eval("Syslog_v.syslog_lists")),
        path(r'syslog/query',eval("Syslog_v.syslog_query")),

        path(r'syslog/list',eval("Syslog_v.syslog_list")),

        path(r'yonghu/register',eval("Yonghu_v.yonghu_register")),
        path(r'yonghu/login',eval("Yonghu_v.yonghu_login")),
        path(r'yonghu/resetPass',eval("Yonghu_v.yonghu_resetPass")),
        path(r'yonghu/session',eval("Yonghu_v.yonghu_session")),
        path(r'yonghu/default',eval("Yonghu_v.yonghu_default")),
        path(r'yonghu/page',eval("Yonghu_v.yonghu_page")),
        path(r'yonghu/autoSort',eval("Yonghu_v.yonghu_autoSort")),
        path(r'yonghu/autoSort2',eval("Yonghu_v.yonghu_autoSort2")),
        path(r'yonghu/save',eval("Yonghu_v.yonghu_save")),
        path(r'yonghu/add',eval("Yonghu_v.yonghu_add")),
        path(r'yonghu/default',eval("Yonghu_v.yonghu_default")),
        path(r'yonghu/update',eval("Yonghu_v.yonghu_update")),
        path(r'yonghu/delete',eval("Yonghu_v.yonghu_delete")),
        path(r'yonghu/importExcel',eval("Yonghu_v.yonghu_importExcel")),
        path(r'yonghu/sendemail',eval("Yonghu_v.yonghu_sendemail")),
        path(r'yonghu/thumbsup/<id_>',eval("Yonghu_v.yonghu_thumbsup")),
        path(r'yonghu/info/<id_>',eval("Yonghu_v.yonghu_info")),
        path(r'yonghu/detail/<id_>',eval("Yonghu_v.yonghu_detail")),
        path(r'yonghu/vote/<id_>',eval("Yonghu_v.yonghu_vote")),

        path(r'yonghu/lists',eval("Yonghu_v.yonghu_lists")),
        path(r'yonghu/query',eval("Yonghu_v.yonghu_query")),

        path(r'yonghu/list',eval("Yonghu_v.yonghu_list")),

        path(r'shicaileibie/default',eval("Shicaileibie_v.shicaileibie_default")),
        path(r'shicaileibie/page',eval("Shicaileibie_v.shicaileibie_page")),
        path(r'shicaileibie/autoSort',eval("Shicaileibie_v.shicaileibie_autoSort")),
        path(r'shicaileibie/autoSort2',eval("Shicaileibie_v.shicaileibie_autoSort2")),
        path(r'shicaileibie/save',eval("Shicaileibie_v.shicaileibie_save")),
        path(r'shicaileibie/add',eval("Shicaileibie_v.shicaileibie_add")),
        path(r'shicaileibie/default',eval("Shicaileibie_v.shicaileibie_default")),
        path(r'shicaileibie/update',eval("Shicaileibie_v.shicaileibie_update")),
        path(r'shicaileibie/delete',eval("Shicaileibie_v.shicaileibie_delete")),
        path(r'shicaileibie/importExcel',eval("Shicaileibie_v.shicaileibie_importExcel")),
        path(r'shicaileibie/sendemail',eval("Shicaileibie_v.shicaileibie_sendemail")),
        path(r'shicaileibie/thumbsup/<id_>',eval("Shicaileibie_v.shicaileibie_thumbsup")),
        path(r'shicaileibie/info/<id_>',eval("Shicaileibie_v.shicaileibie_info")),
        path(r'shicaileibie/detail/<id_>',eval("Shicaileibie_v.shicaileibie_detail")),
        path(r'shicaileibie/vote/<id_>',eval("Shicaileibie_v.shicaileibie_vote")),

        path(r'shicaileibie/lists',eval("Shicaileibie_v.shicaileibie_lists")),
        path(r'shicaileibie/query',eval("Shicaileibie_v.shicaileibie_query")),

        path(r'shicaileibie/list',eval("Shicaileibie_v.shicaileibie_list")),

        path(r'shicaixinxi/value/<xColumnName>/<yColumnName>/<timeStatType>',
             eval("Shicaixinxi_v.shicaixinxi_value")),
        path(r'shicaixinxi/value/<xColumnName>/<yColumnName>',
             eval("Shicaixinxi_v.shicaixinxi_o_value")),
        path(r'shicaixinxi/group/<columnName>', eval("Shicaixinxi_v.shicaixinxi_group")),
        path(r'shicaixinxi/valueMul/<xColumnName>/<timeStatType>',
             eval("Shicaixinxi_v.shicaixinxi_valueMul")),
        path(r'shicaixinxi/valueMul/<xColumnName>', eval("Shicaixinxi_v.shicaixinxi_o_valueMul")),
        path(r'shicaixinxi/default',eval("Shicaixinxi_v.shicaixinxi_default")),
        path(r'shicaixinxi/page',eval("Shicaixinxi_v.shicaixinxi_page")),
        path(r'shicaixinxi/autoSort',eval("Shicaixinxi_v.shicaixinxi_autoSort")),
        path(r'shicaixinxi/autoSort2',eval("Shicaixinxi_v.shicaixinxi_autoSort2")),
        path(r'shicaixinxi/save',eval("Shicaixinxi_v.shicaixinxi_save")),
        path(r'shicaixinxi/add',eval("Shicaixinxi_v.shicaixinxi_add")),
        path(r'shicaixinxi/default',eval("Shicaixinxi_v.shicaixinxi_default")),
        path(r'shicaixinxi/update',eval("Shicaixinxi_v.shicaixinxi_update")),
        path(r'shicaixinxi/delete',eval("Shicaixinxi_v.shicaixinxi_delete")),
        path(r'shicaixinxi/importExcel',eval("Shicaixinxi_v.shicaixinxi_importExcel")),
        path(r'shicaixinxi/sendemail',eval("Shicaixinxi_v.shicaixinxi_sendemail")),
        path(r'shicaixinxi/thumbsup/<id_>',eval("Shicaixinxi_v.shicaixinxi_thumbsup")),
        path(r'shicaixinxi/info/<id_>',eval("Shicaixinxi_v.shicaixinxi_info")),
        path(r'shicaixinxi/detail/<id_>',eval("Shicaixinxi_v.shicaixinxi_detail")),
        path(r'shicaixinxi/vote/<id_>',eval("Shicaixinxi_v.shicaixinxi_vote")),

        path(r'shicaixinxi/lists',eval("Shicaixinxi_v.shicaixinxi_lists")),
        path(r'shicaixinxi/query',eval("Shicaixinxi_v.shicaixinxi_query")),
        path(r'shicaixinxi/count',eval("Shicaixinxi_v.shicaixinxi_count")),

        path(r'shicaixinxi/list',eval("Shicaixinxi_v.shicaixinxi_list")),

        path(r'storeup/default',eval("Storeup_v.storeup_default")),
        path(r'storeup/page',eval("Storeup_v.storeup_page")),
        path(r'storeup/autoSort',eval("Storeup_v.storeup_autoSort")),
        path(r'storeup/autoSort2',eval("Storeup_v.storeup_autoSort2")),
        path(r'storeup/save',eval("Storeup_v.storeup_save")),
        path(r'storeup/add',eval("Storeup_v.storeup_add")),
        path(r'storeup/default',eval("Storeup_v.storeup_default")),
        path(r'storeup/update',eval("Storeup_v.storeup_update")),
        path(r'storeup/delete',eval("Storeup_v.storeup_delete")),
        path(r'storeup/importExcel',eval("Storeup_v.storeup_importExcel")),
        path(r'storeup/sendemail',eval("Storeup_v.storeup_sendemail")),
        path(r'storeup/thumbsup/<id_>',eval("Storeup_v.storeup_thumbsup")),
        path(r'storeup/info/<id_>',eval("Storeup_v.storeup_info")),
        path(r'storeup/detail/<id_>',eval("Storeup_v.storeup_detail")),
        path(r'storeup/vote/<id_>',eval("Storeup_v.storeup_vote")),

        path(r'storeup/lists',eval("Storeup_v.storeup_lists")),
        path(r'storeup/query',eval("Storeup_v.storeup_query")),

        path(r'storeup/list',eval("Storeup_v.storeup_list")),

        path(r'chat/default',eval("Chat_v.chat_default")),
        path(r'chat/page',eval("Chat_v.chat_page")),
        path(r'chat/autoSort',eval("Chat_v.chat_autoSort")),
        path(r'chat/autoSort2',eval("Chat_v.chat_autoSort2")),
        path(r'chat/save',eval("Chat_v.chat_save")),
        path(r'chat/add',eval("Chat_v.chat_add")),
        path(r'chat/default',eval("Chat_v.chat_default")),
        path(r'chat/update',eval("Chat_v.chat_update")),
        path(r'chat/delete',eval("Chat_v.chat_delete")),
        path(r'chat/importExcel',eval("Chat_v.chat_importExcel")),
        path(r'chat/sendemail',eval("Chat_v.chat_sendemail")),
        path(r'chat/thumbsup/<id_>',eval("Chat_v.chat_thumbsup")),
        path(r'chat/info/<id_>',eval("Chat_v.chat_info")),
        path(r'chat/detail/<id_>',eval("Chat_v.chat_detail")),
        path(r'chat/vote/<id_>',eval("Chat_v.chat_vote")),

        path(r'chat/lists',eval("Chat_v.chat_lists")),
        path(r'chat/query',eval("Chat_v.chat_query")),

        path(r'chat/list',eval("Chat_v.chat_list")),

        path(r'chathelper/default',eval("Chathelper_v.chathelper_default")),
        path(r'chathelper/page',eval("Chathelper_v.chathelper_page")),
        path(r'chathelper/autoSort',eval("Chathelper_v.chathelper_autoSort")),
        path(r'chathelper/autoSort2',eval("Chathelper_v.chathelper_autoSort2")),
        path(r'chathelper/save',eval("Chathelper_v.chathelper_save")),
        path(r'chathelper/add',eval("Chathelper_v.chathelper_add")),
        path(r'chathelper/default',eval("Chathelper_v.chathelper_default")),
        path(r'chathelper/update',eval("Chathelper_v.chathelper_update")),
        path(r'chathelper/delete',eval("Chathelper_v.chathelper_delete")),
        path(r'chathelper/importExcel',eval("Chathelper_v.chathelper_importExcel")),
        path(r'chathelper/sendemail',eval("Chathelper_v.chathelper_sendemail")),
        path(r'chathelper/thumbsup/<id_>',eval("Chathelper_v.chathelper_thumbsup")),
        path(r'chathelper/info/<id_>',eval("Chathelper_v.chathelper_info")),
        path(r'chathelper/detail/<id_>',eval("Chathelper_v.chathelper_detail")),
        path(r'chathelper/vote/<id_>',eval("Chathelper_v.chathelper_vote")),

        path(r'chathelper/lists',eval("Chathelper_v.chathelper_lists")),
        path(r'chathelper/query',eval("Chathelper_v.chathelper_query")),

        path(r'chathelper/list',eval("Chathelper_v.chathelper_list")),

        path(r'diaoliaofenlei/default',eval("Diaoliaofenlei_v.diaoliaofenlei_default")),
        path(r'diaoliaofenlei/page',eval("Diaoliaofenlei_v.diaoliaofenlei_page")),
        path(r'diaoliaofenlei/autoSort',eval("Diaoliaofenlei_v.diaoliaofenlei_autoSort")),
        path(r'diaoliaofenlei/autoSort2',eval("Diaoliaofenlei_v.diaoliaofenlei_autoSort2")),
        path(r'diaoliaofenlei/save',eval("Diaoliaofenlei_v.diaoliaofenlei_save")),
        path(r'diaoliaofenlei/add',eval("Diaoliaofenlei_v.diaoliaofenlei_add")),
        path(r'diaoliaofenlei/default',eval("Diaoliaofenlei_v.diaoliaofenlei_default")),
        path(r'diaoliaofenlei/update',eval("Diaoliaofenlei_v.diaoliaofenlei_update")),
        path(r'diaoliaofenlei/delete',eval("Diaoliaofenlei_v.diaoliaofenlei_delete")),
        path(r'diaoliaofenlei/importExcel',eval("Diaoliaofenlei_v.diaoliaofenlei_importExcel")),
        path(r'diaoliaofenlei/sendemail',eval("Diaoliaofenlei_v.diaoliaofenlei_sendemail")),
        path(r'diaoliaofenlei/thumbsup/<id_>',eval("Diaoliaofenlei_v.diaoliaofenlei_thumbsup")),
        path(r'diaoliaofenlei/info/<id_>',eval("Diaoliaofenlei_v.diaoliaofenlei_info")),
        path(r'diaoliaofenlei/detail/<id_>',eval("Diaoliaofenlei_v.diaoliaofenlei_detail")),
        path(r'diaoliaofenlei/vote/<id_>',eval("Diaoliaofenlei_v.diaoliaofenlei_vote")),

        path(r'diaoliaofenlei/lists',eval("Diaoliaofenlei_v.diaoliaofenlei_lists")),
        path(r'diaoliaofenlei/query',eval("Diaoliaofenlei_v.diaoliaofenlei_query")),

        path(r'diaoliaofenlei/list',eval("Diaoliaofenlei_v.diaoliaofenlei_list")),

        path(r'jiatingdiaoliao/default',eval("Jiatingdiaoliao_v.jiatingdiaoliao_default")),
        path(r'jiatingdiaoliao/page',eval("Jiatingdiaoliao_v.jiatingdiaoliao_page")),
        path(r'jiatingdiaoliao/autoSort',eval("Jiatingdiaoliao_v.jiatingdiaoliao_autoSort")),
        path(r'jiatingdiaoliao/autoSort2',eval("Jiatingdiaoliao_v.jiatingdiaoliao_autoSort2")),
        path(r'jiatingdiaoliao/save',eval("Jiatingdiaoliao_v.jiatingdiaoliao_save")),
        path(r'jiatingdiaoliao/add',eval("Jiatingdiaoliao_v.jiatingdiaoliao_add")),
        path(r'jiatingdiaoliao/default',eval("Jiatingdiaoliao_v.jiatingdiaoliao_default")),
        path(r'jiatingdiaoliao/update',eval("Jiatingdiaoliao_v.jiatingdiaoliao_update")),
        path(r'jiatingdiaoliao/delete',eval("Jiatingdiaoliao_v.jiatingdiaoliao_delete")),
        path(r'jiatingdiaoliao/importExcel',eval("Jiatingdiaoliao_v.jiatingdiaoliao_importExcel")),
        path(r'jiatingdiaoliao/sendemail',eval("Jiatingdiaoliao_v.jiatingdiaoliao_sendemail")),
        path(r'jiatingdiaoliao/thumbsup/<id_>',eval("Jiatingdiaoliao_v.jiatingdiaoliao_thumbsup")),
        path(r'jiatingdiaoliao/info/<id_>',eval("Jiatingdiaoliao_v.jiatingdiaoliao_info")),
        path(r'jiatingdiaoliao/detail/<id_>',eval("Jiatingdiaoliao_v.jiatingdiaoliao_detail")),
        path(r'jiatingdiaoliao/vote/<id_>',eval("Jiatingdiaoliao_v.jiatingdiaoliao_vote")),

        path(r'jiatingdiaoliao/lists',eval("Jiatingdiaoliao_v.jiatingdiaoliao_lists")),
        path(r'jiatingdiaoliao/query',eval("Jiatingdiaoliao_v.jiatingdiaoliao_query")),

        path(r'jiatingdiaoliao/list',eval("Jiatingdiaoliao_v.jiatingdiaoliao_list")),

        path(r'popupremind/default',eval("PopupRemind_v.popup_remind_default")),
        path(r'popupremind/page',eval("PopupRemind_v.popup_remind_page")),
        path(r'popupremind/autoSort',eval("PopupRemind_v.popup_remind_autoSort")),
        path(r'popupremind/autoSort2',eval("PopupRemind_v.popup_remind_autoSort2")),
        path(r'popupremind/save',eval("PopupRemind_v.popup_remind_save")),
        path(r'popupremind/add',eval("PopupRemind_v.popup_remind_add")),
        path(r'popupremind/default',eval("PopupRemind_v.popup_remind_default")),
        path(r'popupremind/update',eval("PopupRemind_v.popup_remind_update")),
        path(r'popupremind/delete',eval("PopupRemind_v.popup_remind_delete")),
        path(r'popupremind/importExcel',eval("PopupRemind_v.popup_remind_importExcel")),
        path(r'popupremind/sendemail',eval("PopupRemind_v.popup_remind_sendemail")),
        path(r'popupremind/thumbsup/<id_>',eval("PopupRemind_v.popup_remind_thumbsup")),
        path(r'popupremind/info/<id_>',eval("PopupRemind_v.popup_remind_info")),
        path(r'popupremind/detail/<id_>',eval("PopupRemind_v.popup_remind_detail")),
        path(r'popupremind/vote/<id_>',eval("PopupRemind_v.popup_remind_vote")),

        path(r'popupremind/lists',eval("PopupRemind_v.popup_remind_lists")),
        path(r'popupremind/query',eval("PopupRemind_v.popup_remind_query")),

        path(r'popupremind/list',eval("PopupRemind_v.popup_remind_list")),

])

urlpatterns.extend(
    [
        path(r'baidu/askai', schema_v.schemaName_askai),
        path(r'cal/<str:tableName>/<str:columnName>', schema_v.schemaName_cal),
        path(r'file/download', schema_v.schemaName_file_download),
        path(r'file/upload', schema_v.schemaName_file_upload),
        path(r'file/encrypt', schema_v.schemaName_file_encrypt),
        path(r'file/decrypt', schema_v.schemaName_file_decrypt),
        path(r'file/<fileName>', schema_v.schemaName_upload),
        path(r'file/<tableName>/<fileName>', schema_v.schemaName_upload_forecast),
        path(r'follow/<tableName>/<columnName>/<level>/<parent>', schema_v.schemaName_follow_level),
        path(r'follow/<tableName>/<columnName>', schema_v.schemaName_follow),
        path(r'location', schema_v.schemaName_location),
        path(r'matchFace', schema_v.schemaName_matchface),
        path(r'option/<tableName>/<columnName>', schema_v.schemaName_option),
        path(r'remind/<tableName>/<columnName>/<type>', schema_v.schemaName_remind_tablename_columnname_type),
        # 前台提醒接口（通用接口，不需要登陆）
        path(r'<tableName>/remind/<columnName>/<type>', schema_v.schemaName_tablename_remind_columnname_type),
        # 后台提醒接口 (每个表的单独接口，需登录)
        path(r'sh/<tableName>', schema_v.schemaName_sh),
        path(r'group/<tableName>/<columnName>', schema_v.schemaName_group_quyu),
        path(r'value/<tableName>/<xColumnName>/<yColumnName>', schema_v.schemaName_value_quyu),
        path(r'value/<tableName>/<xColumnName>/<yColumnName>/<timeStatType>', schema_v.schemaName_value_riqitj),
        path(r'spider/<tableName>', schema_v.schemaName_spider),
        path(r'mysqldump', schema_v.schemaName_mysqldump),
    ]
)

