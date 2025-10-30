/**
 * Tipo TypeScript para una respuesta de API estándar
 */
interface ApiResponse<T = any> {
  /**
   * Indica si la solicitud fue exitosa
   */
  success: boolean;
  
  /**
   * Código de estado HTTP
   */
  status: number;
  
  /**
   * Mensaje descriptivo
   */
  message?: string;
  
  /**
   * Datos de la respuesta (puede ser de cualquier tipo)
   */
  data?: T;
  
  /**
   * Error opcional en caso de falla
   */
  error?: {
    code?: string;
    message: string;
    details?: any;
  };
  
  /**
   * Timestamp de la respuesta
   */
  timestamp?: string;
}

export type { ApiResponse };