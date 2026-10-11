import type { BusinessEntity, BusinessId } from "./business_identity.ts";

export interface OrgSetting extends BusinessEntity<"org_setting"> {
  readonly orgId: BusinessId<"org">;
  readonly code: string;
  readonly value: string;
}

export interface OrgOfficeSetting extends BusinessEntity<"org_office_setting"> {
  readonly orgOfficeId: BusinessId<"org_office">;
  readonly code: string;
  readonly value: string;
}

export interface UserSetting extends BusinessEntity<"user_setting"> {
  readonly userId: BusinessId<"user">;
  readonly code: string;
  readonly value: string;
}
