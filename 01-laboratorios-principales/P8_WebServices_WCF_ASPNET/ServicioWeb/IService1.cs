using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Serialization;
using System.ServiceModel;
using System.ServiceModel.Web;
using System.Text;

namespace ServicioWeb
{
    [ServiceContract]
    public interface IService1
    {
        [OperationContract]
        void BorrarFoto(string foto);

        [OperationContract]
        void AñadirFoto(string foto, string nombre, string autor, string descripcion);
    }
}
