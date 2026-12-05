# Maria Leal Nails Studio — proyecto inicial

Este ZIP contiene una primera estructura funcional para la página pública y el panel administrativo. **No está conectado todavía a una cuenta real de Supabase ni publicado en internet.** No se deben introducir credenciales privadas en el repositorio.

## Incluye
- `index.html`: página pública adaptable a celular y computador.
- `admin.html`: panel privado con acceso por Supabase Auth.
- `app.js` y `admin.js`: carga de contenido, subida y borrado real de fotos, alta/baja de servicios.
- `styles.css`: estilos iniciales rosa suave y elegante.
- `config.js`: configuración pública que se completa al crear Supabase.
- `supabase/schema.sql`: tablas, RLS y políticas iniciales.
- `assets/`: carpeta para recursos de marca. El logotipo original debe añadirse aquí sin alterarlo.

## Antes de publicarlo
1. Crear un proyecto en Supabase.
2. En Storage, crear un bucket llamado `nail-photos` y marcarlo como **Public** para que la galería pública pueda mostrar las fotos.
3. Ejecutar `supabase/schema.sql` en SQL Editor.
4. En Authentication, crear el usuario administrador con un correo y una contraseña propios.
5. Copiar el UUID de ese usuario desde Authentication y ejecutar en SQL Editor:
   ```sql
   insert into public.app_admins(user_id) values ('UUID_DEL_USUARIO_ADMIN');
   ```
6. Copiar Project URL y la clave pública/publishable (o anon legacy) desde Project Settings > API y pegarlas en `config.js`.
7. Verificar que el número de WhatsApp en `config.js` sea el correcto antes de publicar.
8. Probar inicio de sesión, subida, publicación, eliminación y permisos desde un segundo navegador sin iniciar sesión.
9. Publicar la carpeta en un hosting estático como Netlify o Vercel.

## Seguridad importante
- `config.js` solo debe contener la URL del proyecto y la clave pública/publishable de Supabase.
- **Nunca** poner la clave `service_role` o una clave secreta en HTML, JavaScript del navegador, GitHub o este ZIP.
- Las políticas RLS y Storage deben probarse antes de abrir el sitio al público.
- La eliminación de fotos borra primero el objeto de Storage y después el registro de `photos`. Si el borrado del archivo falla, el registro no se elimina.
- El indicador del panel muestra el tamaño de los archivos que puede listar; no reemplaza el medidor oficial de cuota del proyecto en Supabase.
- La galería pública está diseñada para fotos que el negocio tenga derecho a publicar y que no expongan datos personales de clientas sin permiso.

## Pendiente de personalización
- Incorporar el archivo original del logotipo, sin redibujarlo ni modificarlo.
- Confirmar textos, catálogo, precios, promociones, dirección y horario.
- Verificar el teléfono de WhatsApp de negocio.
- Configurar dominio propio si se desea.
- Añadir edición completa de publicaciones/promociones y gestión de textos desde el panel en una siguiente iteración.

## Ejecutar localmente
Abre `index.html` en un navegador para ver la maqueta. Para probar la integración real, configura Supabase y sirve la carpeta mediante un servidor local o el hosting elegido. La versión sin configuración muestra los mensajes de preparación.
