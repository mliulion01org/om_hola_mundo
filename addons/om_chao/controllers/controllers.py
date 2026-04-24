# -*- coding: utf-8 -*-
# from odoo import http


# class OmChao(http.Controller):
#     @http.route('/om_chao/om_chao', auth='public')
#     def index(self, **kw):
#         return "Hello, world"

#     @http.route('/om_chao/om_chao/objects', auth='public')
#     def list(self, **kw):
#         return http.request.render('om_chao.listing', {
#             'root': '/om_chao/om_chao',
#             'objects': http.request.env['om_chao.om_chao'].search([]),
#         })

#     @http.route('/om_chao/om_chao/objects/<model("om_chao.om_chao"):obj>', auth='public')
#     def object(self, obj, **kw):
#         return http.request.render('om_chao.object', {
#             'object': obj
#         })

