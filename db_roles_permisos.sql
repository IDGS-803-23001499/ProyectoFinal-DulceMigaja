USE dulce_migaja;

DROP USER IF EXISTS 'dm_admin'@'localhost';
DROP USER IF EXISTS 'dm_empleado'@'localhost';
DROP USER IF EXISTS 'dm_panadero'@'localhost';
DROP USER IF EXISTS 'dm_cliente'@'localhost';

DROP ROLE IF EXISTS rol_admin;
DROP ROLE IF EXISTS rol_empleado;
DROP ROLE IF EXISTS rol_panadero;
DROP ROLE IF EXISTS rol_cliente;

CREATE ROLE rol_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.usuarios              TO rol_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.roles                 TO rol_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.sesiones              TO rol_admin;

GRANT SELECT, INSERT, UPDATE         ON dulce_migaja.proveedores           TO rol_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.materias_primas       TO rol_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.unidades_presentacion TO rol_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.ajustes_inventario    TO rol_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.mermas                TO rol_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.compras               TO rol_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.detalle_compras       TO rol_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.productos             TO rol_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.inventario_pt         TO rol_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.productos_terminados  TO rol_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.cajas                 TO rol_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.caja_productos        TO rol_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.tamanios_charola      TO rol_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.recetas               TO rol_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.detalle_recetas       TO rol_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.produccion_diaria               TO rol_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.produccion_diaria_detalle       TO rol_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.produccion_diaria_linea_prod    TO rol_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.produccion_diaria_insumos       TO rol_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.plantillas_produccion           TO rol_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.plantillas_produccion_detalle   TO rol_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.plantillas_produccion_linea_prod TO rol_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.produccion             TO rol_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.detalle_produccion     TO rol_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.lotes_produccion_caja  TO rol_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.insumos_lote_caja      TO rol_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.salida_inventario_lote TO rol_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.ventas                TO rol_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.detalle_ventas        TO rol_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.cortes_diarios        TO rol_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.tickets               TO rol_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.pedidos                TO rol_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.detalle_pedidos        TO rol_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.pedido_productos       TO rol_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.historial_pedidos      TO rol_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.notificaciones_pedidos TO rol_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.salidas_efectivo      TO rol_admin;

GRANT SELECT, INSERT ON dulce_migaja.logs_sistema        TO rol_admin;
GRANT SELECT, INSERT ON dulce_migaja.log_imagen_producto TO rol_admin;

GRANT CREATE TEMPORARY TABLES ON dulce_migaja.* TO rol_admin;


GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_crear_usuario             TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_editar_usuario            TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_cambiar_estatus_usuario   TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_cambiar_password          TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_registrar_cliente         TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_actualizar_perfil_cliente TO rol_admin;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_crear_pedido_compra       TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_agregar_detalle_compra    TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_cancelar_compra           TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_finalizar_compra          TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_crear_unidad_compra       TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_limpiar_detalles_compra   TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_corregir_precio_compra    TO rol_admin;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_registrar_salida_manual   TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_aprobar_salida            TO rol_admin;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_crear_proveedor           TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_editar_proveedor          TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_toggle_proveedor          TO rol_admin;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_crear_materia_prima       TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_editar_materia_prima      TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_toggle_materia_prima      TO rol_admin;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_crear_producto            TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_editar_producto           TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_toggle_producto           TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_actualizar_imagen_producto TO rol_admin;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_crear_receta              TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_editar_receta             TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_toggle_receta             TO rol_admin;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_pd_crear_cabecera         TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_pd_calcular_insumos       TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_pd_iniciar                TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_pd_finalizar              TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_pd_cancelar               TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_pd_lista                  TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_pd_guardar_plantilla      TO rol_admin;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_crear_orden_produccion     TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_iniciar_orden_produccion   TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_finalizar_orden_produccion TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_cancelar_orden_produccion  TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_detalle_orden_produccion   TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_lista_ordenes_produccion   TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_registrar_produccion       TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_iniciar_produccion_pedido  TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_terminar_produccion_pedido TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_verificar_insumos_pedido   TO rol_admin;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_crear_venta               TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_cancelar_venta            TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_detalle_venta             TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_lista_ventas              TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_catalogo_ventas           TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_crear_venta_desde_pedido  TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_registrar_venta_caja      TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_corte_generar             TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_corte_resumen             TO rol_admin;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_catalogo_tienda           TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_catalogo_pedido           TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_crear_pedido              TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_crear_pedido_caja         TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_pedido_express            TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_aprobar_pedido            TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_rechazar_pedido           TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_marcar_listo_pedido       TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_marcar_entregado_pedido   TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_cambiar_estado_pedido     TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_detalle_pedido            TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_lista_pedidos_interna     TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_siguiente_folio_pedido    TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_mis_pedidos_cliente       TO rol_admin;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_registrar_merma              TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_registrar_merma_producto     TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_listar_mermas                TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_listar_mermas_productos      TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_mermas_materias_primas       TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_mermas_productos_terminados  TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_estadisticas_mermas          TO rol_admin;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_dash_mp_criticas             TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_dash_salidas_efectivo        TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_dash_top_productos           TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_dash_utilidad_por_producto   TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_dash_ventas_totales          TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_kpi_costo_utilidad           TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_reporte_costo_utilidad       TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_reporte_utilidad_ventas      TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_detalle_costo_producto       TO rol_admin;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_badge_notifs                 TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_notificaciones_cliente       TO rol_admin;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_marcar_notifs_leidas         TO rol_admin;


GRANT SELECT ON dulce_migaja.vw_usuarios                     TO rol_admin;
GRANT SELECT ON dulce_migaja.vw_compras                      TO rol_admin;
GRANT SELECT ON dulce_migaja.vw_salidas_efectivo             TO rol_admin;
GRANT SELECT ON dulce_migaja.vw_produccion_diaria            TO rol_admin;
GRANT SELECT ON dulce_migaja.vw_materias_primas              TO rol_admin;
GRANT SELECT ON dulce_migaja.v_costo_promedio_materia        TO rol_admin;
GRANT SELECT ON dulce_migaja.v_ultimo_costo_materia          TO rol_admin;
GRANT SELECT ON dulce_migaja.vw_productos                    TO rol_admin;
GRANT SELECT ON dulce_migaja.vw_productos_stock              TO rol_admin;
GRANT SELECT ON dulce_migaja.vw_recetas                      TO rol_admin;
GRANT SELECT ON dulce_migaja.v_recetas_explosion             TO rol_admin;
GRANT SELECT ON dulce_migaja.v_recetas_por_tamanio           TO rol_admin;
GRANT SELECT ON dulce_migaja.vw_ventas_caja                  TO rol_admin;
GRANT SELECT ON dulce_migaja.vw_ventas_consolidadas          TO rol_admin;
GRANT SELECT ON dulce_migaja.vw_corte_ventas_dia             TO rol_admin;
GRANT SELECT ON dulce_migaja.vw_top_productos_vendidos       TO rol_admin;
GRANT SELECT ON dulce_migaja.vw_dash_ventas_consolidadas     TO rol_admin;
GRANT SELECT ON dulce_migaja.vw_dash_piezas_vendidas         TO rol_admin;
GRANT SELECT ON dulce_migaja.vw_dash_mp_criticas             TO rol_admin;
GRANT SELECT ON dulce_migaja.v_conteo_pedidos_por_estado     TO rol_admin;
GRANT SELECT ON dulce_migaja.v_pedidos_resumen               TO rol_admin;
GRANT SELECT ON dulce_migaja.v_detalle_pedido                TO rol_admin;
GRANT SELECT ON dulce_migaja.v_historial_pedido              TO rol_admin;
GRANT SELECT ON dulce_migaja.v_notificaciones_cliente        TO rol_admin;
GRANT SELECT ON dulce_migaja.v_pedido_detalle_completo       TO rol_admin;
GRANT SELECT ON dulce_migaja.v_cajas_detalle                 TO rol_admin;
GRANT SELECT ON dulce_migaja.v_caja_pedido                   TO rol_admin;

SHOW GRANTS FOR rol_admin;


CREATE ROLE rol_empleado;

GRANT SELECT ON dulce_migaja.roles    TO rol_empleado;
GRANT SELECT ON dulce_migaja.usuarios TO rol_empleado;

GRANT SELECT, INSERT, UPDATE ON dulce_migaja.proveedores           TO rol_empleado;

GRANT SELECT, INSERT, UPDATE ON dulce_migaja.materias_primas       TO rol_empleado;
GRANT SELECT, INSERT, UPDATE ON dulce_migaja.unidades_presentacion TO rol_empleado;
GRANT SELECT, INSERT         ON dulce_migaja.ajustes_inventario    TO rol_empleado;

GRANT SELECT, INSERT         ON dulce_migaja.mermas                TO rol_empleado;

GRANT SELECT, INSERT, UPDATE ON dulce_migaja.compras               TO rol_empleado;
GRANT SELECT, INSERT, UPDATE ON dulce_migaja.detalle_compras       TO rol_empleado;

GRANT SELECT, INSERT, UPDATE ON dulce_migaja.productos             TO rol_empleado;
GRANT SELECT, INSERT, UPDATE ON dulce_migaja.inventario_pt         TO rol_empleado;
GRANT SELECT                 ON dulce_migaja.productos_terminados  TO rol_empleado;

GRANT SELECT, INSERT, UPDATE ON dulce_migaja.cajas                 TO rol_empleado;
GRANT SELECT, INSERT, UPDATE ON dulce_migaja.caja_productos        TO rol_empleado;
GRANT SELECT                 ON dulce_migaja.tamanios_charola      TO rol_empleado;

GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.recetas               TO rol_empleado;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.detalle_recetas       TO rol_empleado;

GRANT SELECT, INSERT ON dulce_migaja.produccion_diaria                TO rol_empleado;
GRANT SELECT, INSERT ON dulce_migaja.produccion_diaria_detalle        TO rol_empleado;
GRANT SELECT, INSERT ON dulce_migaja.produccion_diaria_linea_prod     TO rol_empleado;
GRANT SELECT         ON dulce_migaja.produccion_diaria_insumos        TO rol_empleado;
GRANT SELECT         ON dulce_migaja.plantillas_produccion            TO rol_empleado;
GRANT SELECT         ON dulce_migaja.plantillas_produccion_detalle    TO rol_empleado;
GRANT SELECT         ON dulce_migaja.plantillas_produccion_linea_prod TO rol_empleado;

GRANT SELECT ON dulce_migaja.produccion             TO rol_empleado;
GRANT SELECT ON dulce_migaja.detalle_produccion     TO rol_empleado;
GRANT SELECT ON dulce_migaja.lotes_produccion_caja  TO rol_empleado;
GRANT SELECT ON dulce_migaja.insumos_lote_caja      TO rol_empleado;
GRANT SELECT ON dulce_migaja.salida_inventario_lote TO rol_empleado;

GRANT SELECT, INSERT, UPDATE ON dulce_migaja.ventas          TO rol_empleado;
GRANT SELECT, INSERT, UPDATE ON dulce_migaja.detalle_ventas  TO rol_empleado;
GRANT SELECT, INSERT, UPDATE ON dulce_migaja.cortes_diarios  TO rol_empleado;
GRANT SELECT, INSERT         ON dulce_migaja.tickets         TO rol_empleado;

GRANT SELECT, INSERT ON dulce_migaja.salidas_efectivo TO rol_empleado;

GRANT SELECT, INSERT, UPDATE ON dulce_migaja.pedidos                TO rol_empleado;
GRANT SELECT, INSERT, UPDATE ON dulce_migaja.detalle_pedidos        TO rol_empleado;
GRANT SELECT, INSERT, UPDATE ON dulce_migaja.pedido_productos       TO rol_empleado;
GRANT SELECT, INSERT         ON dulce_migaja.historial_pedidos      TO rol_empleado;
GRANT SELECT                 ON dulce_migaja.notificaciones_pedidos TO rol_empleado;

GRANT SELECT, INSERT ON dulce_migaja.logs_sistema        TO rol_empleado;
GRANT SELECT, INSERT ON dulce_migaja.log_imagen_producto TO rol_empleado;

GRANT CREATE TEMPORARY TABLES ON dulce_migaja.* TO rol_empleado;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_cambiar_password          TO rol_empleado;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_crear_receta              TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_editar_receta             TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_toggle_receta             TO rol_empleado;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_crear_proveedor           TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_editar_proveedor          TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_toggle_proveedor          TO rol_empleado;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_crear_materia_prima       TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_editar_materia_prima      TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_toggle_materia_prima      TO rol_empleado;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_crear_producto            TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_editar_producto           TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_toggle_producto           TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_actualizar_imagen_producto TO rol_empleado;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_crear_pedido_compra       TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_agregar_detalle_compra    TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_cancelar_compra           TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_finalizar_compra          TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_crear_unidad_compra       TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_limpiar_detalles_compra   TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_corregir_precio_compra    TO rol_empleado;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_registrar_salida_manual   TO rol_empleado;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_pd_crear_cabecera         TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_pd_calcular_insumos       TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_pd_lista                  TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_pd_guardar_plantilla      TO rol_empleado;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_lista_ordenes_produccion  TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_detalle_orden_produccion  TO rol_empleado;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_crear_venta               TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_cancelar_venta            TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_detalle_venta             TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_lista_ventas              TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_catalogo_ventas           TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_crear_venta_desde_pedido  TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_registrar_venta_caja      TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_corte_generar             TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_corte_resumen             TO rol_empleado;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_catalogo_tienda           TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_catalogo_pedido           TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_aprobar_pedido            TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_rechazar_pedido           TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_marcar_listo_pedido       TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_marcar_entregado_pedido   TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_cambiar_estado_pedido     TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_detalle_pedido            TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_lista_pedidos_interna     TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_siguiente_folio_pedido    TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_verificar_insumos_pedido  TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_iniciar_produccion_pedido TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_terminar_produccion_pedido TO rol_empleado;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_registrar_merma           TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_listar_mermas             TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_mermas_materias_primas    TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_estadisticas_mermas       TO rol_empleado;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_badge_notifs              TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_marcar_notifs_leidas      TO rol_empleado;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_dash_top_productos 		 TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_dash_mp_criticas 		 TO rol_empleado;

GRANT SELECT ON dulce_migaja.vw_usuarios                  TO rol_empleado;
GRANT SELECT ON dulce_migaja.vw_compras                   TO rol_empleado;
GRANT SELECT ON dulce_migaja.vw_salidas_efectivo          TO rol_empleado;
GRANT SELECT ON dulce_migaja.vw_produccion_diaria         TO rol_empleado;
GRANT SELECT ON dulce_migaja.vw_materias_primas           TO rol_empleado;
GRANT SELECT ON dulce_migaja.vw_productos                 TO rol_empleado;
GRANT SELECT ON dulce_migaja.vw_productos_stock           TO rol_empleado;
GRANT SELECT ON dulce_migaja.vw_recetas                   TO rol_empleado;
GRANT SELECT ON dulce_migaja.vw_ventas_caja               TO rol_empleado;
GRANT SELECT ON dulce_migaja.vw_ventas_consolidadas       TO rol_empleado;
GRANT SELECT ON dulce_migaja.vw_corte_ventas_dia          TO rol_empleado;
GRANT SELECT ON dulce_migaja.vw_top_productos_vendidos    TO rol_empleado;
GRANT SELECT ON dulce_migaja.vw_dash_piezas_vendidas      TO rol_empleado;
GRANT SELECT ON dulce_migaja.vw_dash_mp_criticas          TO rol_empleado;
GRANT SELECT ON dulce_migaja.v_conteo_pedidos_por_estado  TO rol_empleado;
GRANT SELECT ON dulce_migaja.v_pedidos_resumen            TO rol_empleado;
GRANT SELECT ON dulce_migaja.v_detalle_pedido             TO rol_empleado;
GRANT SELECT ON dulce_migaja.v_historial_pedido           TO rol_empleado;
GRANT SELECT ON dulce_migaja.v_pedido_detalle_completo    TO rol_empleado;
GRANT SELECT ON dulce_migaja.v_recetas_explosion          TO rol_empleado;
GRANT SELECT ON dulce_migaja.v_recetas_por_tamanio        TO rol_empleado;
GRANT SELECT ON dulce_migaja.v_costo_promedio_materia     TO rol_empleado;
GRANT SELECT ON dulce_migaja.v_ultimo_costo_materia       TO rol_empleado;
GRANT SELECT ON dulce_migaja.v_cajas_detalle              TO rol_empleado;
GRANT SELECT ON dulce_migaja.v_caja_pedido                TO rol_empleado;

SHOW GRANTS FOR rol_empleado;


CREATE ROLE rol_panadero;

GRANT SELECT ON dulce_migaja.roles                 TO rol_panadero;
GRANT SELECT ON dulce_migaja.usuarios              TO rol_panadero;
GRANT SELECT ON dulce_migaja.productos             TO rol_panadero;
GRANT SELECT ON dulce_migaja.inventario_pt         TO rol_panadero;
GRANT SELECT ON dulce_migaja.recetas               TO rol_panadero;
GRANT SELECT ON dulce_migaja.detalle_recetas       TO rol_panadero;
GRANT SELECT ON dulce_migaja.materias_primas       TO rol_panadero;
GRANT SELECT ON dulce_migaja.unidades_presentacion TO rol_panadero;
GRANT SELECT ON dulce_migaja.tamanios_charola      TO rol_panadero;

GRANT SELECT ON dulce_migaja.compras               TO rol_panadero;
GRANT SELECT ON dulce_migaja.detalle_compras       TO rol_panadero;

GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.produccion_diaria                TO rol_panadero;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.produccion_diaria_detalle        TO rol_panadero;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.produccion_diaria_linea_prod     TO rol_panadero;
GRANT SELECT, INSERT, UPDATE         ON dulce_migaja.produccion_diaria_insumos        TO rol_panadero;
GRANT SELECT                         ON dulce_migaja.plantillas_produccion            TO rol_panadero;
GRANT SELECT                         ON dulce_migaja.plantillas_produccion_detalle    TO rol_panadero;
GRANT SELECT                         ON dulce_migaja.plantillas_produccion_linea_prod TO rol_panadero;

GRANT SELECT, INSERT, UPDATE         ON dulce_migaja.produccion             TO rol_panadero;
GRANT SELECT, INSERT, UPDATE, DELETE ON dulce_migaja.detalle_produccion     TO rol_panadero;
GRANT SELECT, INSERT, UPDATE         ON dulce_migaja.lotes_produccion_caja  TO rol_panadero;
GRANT SELECT, INSERT, UPDATE         ON dulce_migaja.insumos_lote_caja      TO rol_panadero;
GRANT SELECT, INSERT, UPDATE         ON dulce_migaja.salida_inventario_lote TO rol_panadero;

GRANT SELECT, UPDATE ON dulce_migaja.materias_primas TO rol_panadero;
GRANT SELECT, UPDATE ON dulce_migaja.inventario_pt   TO rol_panadero;

GRANT SELECT, INSERT ON dulce_migaja.mermas TO rol_panadero;

GRANT SELECT ON dulce_migaja.pedidos          TO rol_panadero;
GRANT SELECT ON dulce_migaja.detalle_pedidos  TO rol_panadero;
GRANT SELECT ON dulce_migaja.pedido_productos TO rol_panadero;
GRANT SELECT ON dulce_migaja.historial_pedidos TO rol_panadero;

GRANT SELECT, INSERT ON dulce_migaja.logs_sistema TO rol_panadero;


GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_cambiar_password            TO rol_panadero;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_pd_crear_cabecera           TO rol_panadero;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_pd_calcular_insumos         TO rol_panadero;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_pd_iniciar                  TO rol_panadero;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_pd_finalizar                TO rol_panadero;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_pd_cancelar                 TO rol_panadero;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_pd_lista                    TO rol_panadero;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_pd_guardar_plantilla        TO rol_panadero;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_crear_orden_produccion      TO rol_panadero;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_iniciar_orden_produccion    TO rol_panadero;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_finalizar_orden_produccion  TO rol_panadero;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_cancelar_orden_produccion   TO rol_panadero;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_detalle_orden_produccion    TO rol_panadero;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_lista_ordenes_produccion    TO rol_panadero;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_registrar_produccion        TO rol_panadero;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_iniciar_produccion_pedido   TO rol_panadero;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_terminar_produccion_pedido  TO rol_panadero;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_verificar_insumos_pedido    TO rol_panadero;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_registrar_merma             TO rol_panadero;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_registrar_merma_producto    TO rol_panadero;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_listar_mermas               TO rol_panadero;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_listar_mermas_productos     TO rol_panadero;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_mermas_materias_primas      TO rol_panadero;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_mermas_productos_terminados TO rol_panadero;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_estadisticas_mermas         TO rol_panadero;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_dash_top_productos 		   TO rol_panadero;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_dash_mp_criticas 		   TO rol_panadero;


GRANT SELECT ON dulce_migaja.vw_compras                  TO rol_panadero;
GRANT SELECT ON dulce_migaja.vw_produccion_diaria        TO rol_panadero;
GRANT SELECT ON dulce_migaja.vw_materias_primas          TO rol_panadero;
GRANT SELECT ON dulce_migaja.vw_productos                TO rol_panadero;
GRANT SELECT ON dulce_migaja.vw_recetas                  TO rol_panadero;
GRANT SELECT ON dulce_migaja.vw_dash_piezas_vendidas 	 TO rol_panadero;
GRANT SELECT ON dulce_migaja.vw_dash_mp_criticas 		 TO rol_panadero;
GRANT SELECT ON dulce_migaja.v_recetas_explosion         TO rol_panadero;
GRANT SELECT ON dulce_migaja.v_recetas_por_tamanio       TO rol_panadero;
GRANT SELECT ON dulce_migaja.v_costo_promedio_materia    TO rol_panadero;
GRANT SELECT ON dulce_migaja.v_ultimo_costo_materia      TO rol_panadero;
GRANT SELECT ON dulce_migaja.v_conteo_pedidos_por_estado TO rol_panadero;
GRANT SELECT ON dulce_migaja.v_pedidos_resumen           TO rol_panadero;

SHOW GRANTS FOR rol_panadero;


CREATE ROLE rol_cliente;

GRANT SELECT ON dulce_migaja.productos         TO rol_cliente;
GRANT SELECT ON dulce_migaja.inventario_pt     TO rol_cliente;
GRANT SELECT ON dulce_migaja.cajas             TO rol_cliente;
GRANT SELECT ON dulce_migaja.caja_productos    TO rol_cliente;
GRANT SELECT ON dulce_migaja.tamanios_charola  TO rol_cliente;

GRANT SELECT, INSERT, UPDATE ON dulce_migaja.pedidos                TO rol_cliente;
GRANT SELECT                 ON dulce_migaja.detalle_pedidos        TO rol_cliente;
GRANT SELECT                 ON dulce_migaja.pedido_productos       TO rol_cliente;
GRANT SELECT                 ON dulce_migaja.historial_pedidos      TO rol_cliente;
GRANT SELECT, UPDATE         ON dulce_migaja.notificaciones_pedidos TO rol_cliente;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_cambiar_password          TO rol_cliente;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_actualizar_perfil_cliente TO rol_cliente;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_registrar_cliente         TO rol_cliente;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_pedido_express            TO rol_cliente;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_pedido_futuro 			 TO rol_cliente;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_mis_pedidos_cliente       TO rol_cliente;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_catalogo_tienda           TO rol_cliente;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_catalogo_pedido           TO rol_cliente;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_detalle_pedido            TO rol_cliente;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_crear_pedido              TO rol_cliente;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_crear_pedido_caja         TO rol_cliente;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_pedido_futuro 			TO rol_cliente;

GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_badge_notifs              TO rol_cliente;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_notificaciones_cliente    TO rol_cliente;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_marcar_notifs_leidas      TO rol_cliente;

GRANT SELECT ON dulce_migaja.v_conteo_pedidos_por_estado TO rol_cliente;
GRANT SELECT ON dulce_migaja.v_detalle_pedido            TO rol_cliente;
GRANT SELECT ON dulce_migaja.v_historial_pedido          TO rol_cliente;
GRANT SELECT ON dulce_migaja.v_notificaciones_cliente    TO rol_cliente;
GRANT SELECT ON dulce_migaja.v_pedidos_resumen           TO rol_cliente;
GRANT SELECT ON dulce_migaja.v_cajas_detalle             TO rol_cliente;
GRANT SELECT ON dulce_migaja.v_caja_pedido               TO rol_cliente;

SHOW GRANTS FOR rol_cliente;


CREATE USER 'dm_admin'@'localhost'    IDENTIFIED BY 'Gujtuc-zitny5-gyskuv';
CREATE USER 'dm_empleado'@'localhost' IDENTIFIED BY 'fomzoh-Poqcoz-0wytqe';
CREATE USER 'dm_panadero'@'localhost' IDENTIFIED BY 'bIdfyq-vycfof-pivwo3';
CREATE USER 'dm_cliente'@'localhost'  IDENTIFIED BY 'vixpam-jidjim-5geDto';


GRANT rol_admin    TO 'dm_admin'@'localhost';
GRANT rol_empleado TO 'dm_empleado'@'localhost';
GRANT rol_panadero TO 'dm_panadero'@'localhost';
GRANT rol_cliente  TO 'dm_cliente'@'localhost';


SET DEFAULT ROLE rol_admin    TO 'dm_admin'@'localhost';
SET DEFAULT ROLE rol_empleado TO 'dm_empleado'@'localhost';
SET DEFAULT ROLE rol_panadero TO 'dm_panadero'@'localhost';
SET DEFAULT ROLE rol_cliente  TO 'dm_cliente'@'localhost';

FLUSH PRIVILEGES;


SHOW GRANTS FOR 'dm_admin'@'localhost';
SHOW GRANTS FOR 'dm_empleado'@'localhost';
SHOW GRANTS FOR 'dm_panadero'@'localhost';
SHOW GRANTS FOR 'dm_cliente'@'localhost';

USE dulce_migaja;

GRANT INSERT, UPDATE ON dulce_migaja.recetas         TO rol_empleado;
GRANT INSERT, UPDATE ON dulce_migaja.detalle_recetas TO rol_empleado;
GRANT CREATE TEMPORARY TABLES ON dulce_migaja.*      TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_crear_receta  TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_editar_receta TO rol_empleado;
GRANT EXECUTE ON PROCEDURE dulce_migaja.sp_toggle_receta TO rol_empleado;

GRANT CREATE TEMPORARY TABLES ON dulce_migaja.*      TO rol_admin;

FLUSH PRIVILEGES;
