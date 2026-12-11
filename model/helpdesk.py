#!/usr/bin/env python3
"""Навчальна модель сервісу заявок. Не є результатом сканування живого сервісу."""
from pytm import TM, Actor, Boundary, Server, Datastore, DatastoreType, Dataflow

tm = TM('HelpDesk - threat model')
tm.description = 'Умовний сервіс технічної підтримки: користувач подає заявку через веб-API, сервер працює зі сховищем заявок. Слабкі місця задані як припущення для аналізу.'
tm.isOrdered = True
external = Boundary('User network')
application = Boundary('Application segment')
data = Boundary('Restricted data segment')
user = Actor('Support portal user', inBoundary=external, description='Користувач, який подає та переглядає заявки')
api = Server('HelpDesk API', inBoundary=application, OS='Linux', description='Обробляє заявки та перевіряє права доступу')
db = Datastore('Ticket storage', inBoundary=data, description='Заявки, контактні дані, статуси', storesPII=True)
db.type = DatastoreType.SQL
api.protocol = 'HTTP'
api.port = 80
db.protocol = 'TCP'
db.port = 5432
api.controls.isHardened = False
api.controls.sanitizesInput = False
api.controls.authorizesSource = False
db.controls.isHardened = False
Dataflow(user, api, 'Submit or read ticket', protocol='HTTP', dstPort=80)
Dataflow(api, db, 'Read or write ticket records', protocol='TCP', dstPort=5432)

if __name__ == '__main__':
    tm.process()
