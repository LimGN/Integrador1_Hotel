package rest;

import model.dto.ReservaDTO;
import model.facade.HotelFacade;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import java.sql.SQLException;
import java.util.List;

@Path("/reservas")
public class ReservaResource {

    @GET
    @Produces(MediaType.APPLICATION_JSON)
    public Response listarTodas() {
        try {
            HotelFacade facade = new HotelFacade();
            List<ReservaDTO> reservas = facade.listarTodasReservas();
            return Response.ok(reservas).build();
        } catch (SQLException e) {
            e.printStackTrace();
            return Response.status(Response.Status.INTERNAL_SERVER_ERROR)
                    .entity("{\"error\":\"Error al obtener reservas\"}")
                    .build();
        }
    }

    @GET
    @Path("/{id}")
    @Produces(MediaType.APPLICATION_JSON)
    public Response obtenerPorId(@PathParam("id") int id) {
        try {
            HotelFacade facade = new HotelFacade();
            ReservaDTO reserva = facade.obtenerReserva(id);
            if (reserva != null) {
                return Response.ok(reserva).build();
            }
            return Response.status(Response.Status.NOT_FOUND)
                    .entity("{\"error\":\"Reserva no encontrada\"}")
                    .build();
        } catch (SQLException e) {
            e.printStackTrace();
            return Response.status(Response.Status.INTERNAL_SERVER_ERROR)
                    .entity("{\"error\":\"Error al obtener la reserva\"}")
                    .build();
        }
    }

    @GET
    @Path("/usuario/{idUsuario}")
    @Produces(MediaType.APPLICATION_JSON)
    public Response listarPorUsuario(@PathParam("idUsuario") int idUsuario) {
        try {
            HotelFacade facade = new HotelFacade();
            List<ReservaDTO> reservas = facade.listarReservasPorUsuario(idUsuario);
            return Response.ok(reservas).build();
        } catch (SQLException e) {
            e.printStackTrace();
            return Response.status(Response.Status.INTERNAL_SERVER_ERROR)
                    .entity("{\"error\":\"Error al obtener reservas del usuario\"}")
                    .build();
        }
    }

    @PUT
    @Path("/{id}/confirmar")
    @Produces(MediaType.APPLICATION_JSON)
    public Response confirmarReserva(@PathParam("id") int id, @QueryParam("metodoPago") String metodoPago) {
        try {
            HotelFacade facade = new HotelFacade();
            boolean resultado = facade.confirmarReserva(id, metodoPago);
            if (resultado) {
                return Response.ok("{\"mensaje\":\"Reserva confirmada exitosamente\"}").build();
            }
            return Response.status(Response.Status.BAD_REQUEST)
                    .entity("{\"error\":\"No se pudo confirmar la reserva\"}")
                    .build();
        } catch (SQLException e) {
            e.printStackTrace();
            return Response.status(Response.Status.INTERNAL_SERVER_ERROR)
                    .entity("{\"error\":\"Error al confirmar la reserva\"}")
                    .build();
        }
    }

    @DELETE
    @Path("/{id}")
    @Produces(MediaType.APPLICATION_JSON)
    public Response cancelarReserva(@PathParam("id") int id, @QueryParam("idUsuario") int idUsuario) {
        try {
            HotelFacade facade = new HotelFacade();
            boolean resultado = facade.cancelarReserva(id, idUsuario);
            if (resultado) {
                return Response.ok("{\"mensaje\":\"Reserva cancelada exitosamente\"}").build();
            }
            return Response.status(Response.Status.BAD_REQUEST)
                    .entity("{\"error\":\"No se pudo cancelar la reserva\"}")
                    .build();
        } catch (SQLException e) {
            e.printStackTrace();
            return Response.status(Response.Status.INTERNAL_SERVER_ERROR)
                    .entity("{\"error\":\"Error al cancelar la reserva\"}")
                    .build();
        }
    }
}