#include "typedefs.h"
#include "card.h"

glm::vec4 CardAtlasUv(i32 Slot)
{
    Assert(Slot >= 0 && Slot < CardAtlasColumns * CardAtlasRows);

    i32 Column = Slot % CardAtlasColumns;
    i32 Row = Slot / CardAtlasColumns;

    f32 Width = 1.0f / (f32)CardAtlasColumns;
    f32 Height = 1.0f / (f32)CardAtlasRows;

    return glm::vec4((f32)Column * Width, 1.0f - (f32)(Row + 1) * Height, Width, Height);
}

card CreateCard(u64 CardAtlas, glm::vec4 FrontUv, glm::vec4 BackUv, glm::vec3 Position, f32 Angle, glm::vec3 Axis, glm::vec4 Tint, card_pile Pile)
{
    card Result = {};

    Result.CardAtlas = CardAtlas;
    Result.FrontUv = FrontUv;
    Result.BackUv = BackUv;
    Result.Position = Position;
    Result.Angle = Angle;
    Result.Axis = Axis;
    Result.Scale = CardSize;
    Result.Tint = Tint;
    Result.Pile = Pile;

    return Result;
}

void card::Update(f32 DeltaTime)
{
    Animation.Update(DeltaTime, &Position, &Angle);
}

glm::mat3 card::RotationMatrix()
{
    return glm::mat3(glm::rotate(glm::mat4(1.0f), Angle, Axis));
}

b32 card::ContainsPoint(glm::vec3 Point)
{
    // NOTE: Point must be on the card plane
    glm::mat3 Rotation = RotationMatrix();
    glm::vec3 Right = Rotation * glm::vec3(1.0f, 0.0f, 0.0f);
    glm::vec3 Up    = Rotation * glm::vec3(0.0f, 1.0f, 0.0f);

    // NOTE: Right and Up are unit length (pure rotation), so the dot products are distances
    glm::vec3 Offset = Point - Position;
    f32 X = glm::dot(Offset, Right);
    f32 Y = glm::dot(Offset, Up);

    glm::vec2 HalfSize = 0.5f * Scale;
    return glm::abs(X) <= HalfSize.x && glm::abs(Y) <= HalfSize.y;
}
