export type UserRole = "farmer" | "staff" | "government";
export type DataFreshness = "Fresh" | "Stale" | "Incomplete";
export type CentreStatus = "Green" | "Yellow" | "Red";

export interface CentreSummary {
  id: number;
  name: string;
  district: string;
  status: CentreStatus;
  freshness: DataFreshness;
  booking_room_qtl: number;
}
