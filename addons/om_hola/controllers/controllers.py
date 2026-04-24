# -*- coding: utf-8 -*-
# from odoo import http


# class OmHola(http.Controller):
#     @http.route('/om_hola/om_hola', auth='public')
#     def index(self, **kw):
#         return "Hello, world"

#     @http.route('/om_hola/om_hola/objects', auth='public')
#     def list(self, **kw):
#         return http.request.render('om_hola.listing', {
#             'root': '/om_hola/om_hola',
#             'objects': http.request.env['om_hola.om_hola'].search([]),
#         })

#     @http.route('/om_hola/om_hola/objects/<model("om_hola.om_hola"):obj>', auth='public')
#     def object(self, obj, **kw):
#         return http.request.render('om_hola.object', {
#             'object': obj
#         })

