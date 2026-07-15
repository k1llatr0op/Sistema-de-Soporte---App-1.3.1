-- Fix CASCADE DELETE for foreign keys in soporteit database
-- Run this SQL in PhpMyAdmin to enable automatic deletion of child records

-- First, clean up any orphaned records that would prevent FK creation
DELETE FROM ticket_bitacora WHERE id_ticket NOT IN (SELECT id_ticket FROM tickets);
DELETE FROM ticket_conf WHERE id_ticketcomun NOT IN (SELECT id_ticket FROM tickets);
DELETE FROM ticket_dm WHERE id_ticketcomun NOT IN (SELECT id_ticket FROM tickets);
DELETE FROM ticket_gar WHERE id_ticketcomun NOT IN (SELECT id_ticket FROM tickets);

-- Add foreign key to ticket_bitacora
ALTER TABLE ticket_bitacora 
ADD CONSTRAINT fk_bitacora_ticket 
FOREIGN KEY (id_ticket) REFERENCES tickets(id_ticket) ON DELETE CASCADE;

-- Add foreign key to ticket_conf
ALTER TABLE ticket_conf 
ADD CONSTRAINT fk_conf_ticket 
FOREIGN KEY (id_ticketcomun) REFERENCES tickets(id_ticket) ON DELETE CASCADE;

-- Add foreign key to ticket_dm
ALTER TABLE ticket_dm 
ADD CONSTRAINT fk_dm_ticket 
FOREIGN KEY (id_ticketcomun) REFERENCES tickets(id_ticket) ON DELETE CASCADE;

-- Add foreign key to ticket_gar
ALTER TABLE ticket_gar 
ADD CONSTRAINT fk_gar_ticket 
FOREIGN KEY (id_ticketcomun) REFERENCES tickets(id_ticket) ON DELETE CASCADE;

-- Note: ticket_evidencias already has CASCADE (fk_ev_ticket)
