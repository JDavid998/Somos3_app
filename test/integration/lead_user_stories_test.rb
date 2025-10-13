require "test_helper"

class LeadUserStoriesTest < ActionDispatch::IntegrationTest
  
  test "lead can search for available building" do
    get search_path
    assert_response :success
    assert_select "h1", "Encuentra Tu Edificio"
    
    
    available_building = buildings(:available_building)
    get search_path, params: { search: available_building.name }
    assert_response :success
    assert_match available_building.name, response.body
  end
  
  test "lead can register new building when not available" do
    get new_building_path
    assert_response :success
    
    
    assert_difference 'Building.count', 1 do
      post buildings_path, params: {
        building: {
          name: "Nuevo Edificio Test",
          address: "Calle Test 123",
          city: "Bogotá",
          state: "Cundinamarca",
          zip_code: "110111"
        }
      }
    end
    
    follow_redirect!
    assert_equal "Edificio registrado exitosamente. Ahora puedes registrarte como lead.", flash[:notice]
  end
  
 
  test "lead can book installation for available building" do
    available_building = buildings(:available_building)
    
    
    get new_building_lead_path(available_building)
    assert_response :success
    
    assert_difference 'Lead.count', 1 do
      post building_leads_path(available_building), params: {
        lead: {
          first_name: "Test",
          last_name: "User",
          email: "testuser@example.com",
          phone: "3001234567",
          interested_plan: "essential"
        }
      }
    end
    
    lead = Lead.last
    follow_redirect!
    
    
    get new_lead_booking_path(lead)
    assert_response :success
    
    tomorrow = Date.tomorrow
    assert_difference 'Booking.count', 1 do
      post lead_bookings_path(lead), params: {
        booking: {
          scheduled_date: tomorrow,
          scheduled_time: "10:00"
        }
      }
    end
    
    booking = Booking.last
    follow_redirect!
    assert_match "¡Instalación Programada!", response.body
  end
end