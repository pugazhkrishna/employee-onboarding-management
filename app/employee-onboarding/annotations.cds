using OnboardingService as service from '../../srv/service';

annotate service.OnboardingRequests with @(

    //-----------------------------------------
    // HEADER
    //-----------------------------------------
    UI.HeaderInfo         : {
        TypeName      : 'Onboarding Request',
        TypeNamePlural: 'Onboarding Requests',
        Title         : {Value: name},
        Description   : {Value: email}
    },

    //-----------------------------------------
    // FIELD GROUP
    //-----------------------------------------
    UI.FieldGroup #General: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Label: 'Email',
                Value: email
            },
            {
                $Type: 'UI.DataField',
                Label: 'Name',
                Value: name
            },
            {
                $Type: 'UI.DataField',
                Label: 'Role',
                Value: role
            },
            {
                $Type: 'UI.DataField',
                Label: 'Project',
                Value: project
            },
            {
                $Type: 'UI.DataField',
                Label: '{i18n>Team}',
                Value: team_code,
            },
            {
                $Type: 'UI.DataField',
                Label: 'Next Action By',
                Value: nextActionBy
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>Status}',
                Value : status_code,
                Criticality : statusCriticality,
                CriticalityRepresentation: #WithIcon
            }
        ]
    },

    //-----------------------------------------
    // LIST PAGE
    //-----------------------------------------
    UI.LineItem           : [
        {
            $Type: 'UI.DataField',
            Value: email
        },
        {
            $Type: 'UI.DataField',
            Value: name
        },
        {
            $Type: 'UI.DataField',
            Value: role
        },
        {
            $Type: 'UI.DataField',
            Value: project
        },
        {
            $Type: 'UI.DataField',
            Value: status.text,
            Label: 'Status',
            Criticality: statusCriticality,
            CriticalityRepresentation:#WithIcon
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action: 'OnboardingService.approveRequest',
            Label : 'Approve',
            Inline: true,
            ![@UI.Hidden]: {$edmJson: {$Not: {$HasRole: 'Approver'}}}

        },
        {
            $Type : 'UI.DataFieldForAction',
            Action: 'OnboardingService.rejectRequest',
            Label : 'Reject',
             Inline: true,
            ![@UI.Hidden]: {$edmJson: {$Not: {$HasRole: 'Approver'}}}
        },
    ],

    //-----------------------------------------
    // OBJECT PAGE SECTIONS
    //-----------------------------------------
   UI.Facets: [
    {
        $Type : 'UI.ReferenceFacet',
        Label : 'General Information',
        Target: '@UI.FieldGroup#General'
    },
],
    UI.Identification : [
        {
            $Type : 'UI.DataField',
            Value : role,
            Label : 'role',
        },
    ],
    UI.FieldGroup #Hujia : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataFieldForAnnotation',
                Target : '@Communication.Contact#contact',
                Label : 'Contact Name',
            },
        ],
    },
    Communication.Contact #contact : {
        $Type : 'Communication.ContactType',
        fn : name,
    },
    UI.FieldGroup #contactone : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : email,
                Label : 'email',
            },
            {
                $Type : 'UI.DataField',
                Value : ID,
                Label : 'ID',
            },
            {
                $Type : 'UI.DataField',
                Value : maxLevel,
                Label : 'maxLevel',
                @UI.Hidden,
            },
            {
                $Type : 'UI.DataField',
                Value : currentLevel,
                Label : 'currentLevel',
            },
        ],
    },
    UI.FieldGroup #contacttwo : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataFieldForAnnotation',
                Target : '@Communication.Contact#contact1',
                Label : 'Contact Name',
            },
        ],
    },
    Communication.Contact #contact1 : {
        $Type : 'Communication.ContactType',
        fn : name,
    },
);


// -----------------------------------------
// VALUE HELP - TEAM
// -----------------------------------------
annotate service.OnboardingRequests with {
    team @Common.ValueList: {
        $Type         : 'Common.ValueListType',
        CollectionPath: 'Teams',
        Parameters    : [
            {
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: team_code,
                ValueListProperty: 'code'
            },
            {
                $Type            : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty: 'name'
            }
        ]
    }
};


annotate service.Comments with @(UI.LineItem: [
    {
        $Type: 'UI.DataField',
        Value: text
    },
    {
        $Type: 'UI.DataField',
        Value: createdAt
    },
    {
        $Type: 'UI.DataField',
        Value: createdBy
    }
],
    UI.LineItem #check : [
        {
            $Type : 'UI.DataField',
            Value : text,
            Label : 'text',
        },
        {
            $Type : 'UI.DataField',
            Value : parent.status.text,
            Label : 'text',
        },
    ],
    UI.FieldGroup #formMacro : {
        Data : [
        ],
    },);
annotate service.OnboardingRequests with {
    status @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Status',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : status_code,
                    ValueListProperty : 'code',
                },
            ],
        },
        Common.Text : status.text,
        Common.Text.@UI.TextArrangement : #TextSeparate   // ✅ THIS FIXES IT

        )};



annotate service.OnboardingRequests with {

//   email      @Common.FieldControl: #Mandatory;
//   name       @Common.FieldControl: #Mandatory;
//   role       @Common.FieldControl: #Mandatory;
//   project    @Common.FieldControl: #Mandatory;
  team  @Common.FieldControl: #Mandatory;
  status @Common.FieldControl: #Mandatory;

};

annotate service.OnboardingRequests with {
  email @Common.IsEmailAddress: true;
  team  @Common.ValueListWithFixedValues: false;
  status @Common.ValueListWithFixedValues: true;
};
