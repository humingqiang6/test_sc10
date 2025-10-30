/**
 * Sealed class to represent different states in the application
 */
sealed class State {
    object Loading : State()
    data class Success(val data: String) : State()
    data class Error(val message: String) : State()
    object Idle : State()
}