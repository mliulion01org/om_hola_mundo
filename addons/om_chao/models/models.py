# -*- coding: utf-8 -*-

# from odoo import models, fields, api


# class om_chao(models.Model):
#     _name = 'om_chao.om_chao'
#     _description = 'om_chao.om_chao'

#     name = fields.Char()
#     value = fields.Integer()
#     value2 = fields.Float(compute="_value_pc", store=True)
#     description = fields.Text()
#
#     @api.depends('value')
#     def _value_pc(self):
#         for record in self:
#             record.value2 = float(record.value) / 100

