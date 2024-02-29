const { ApolloServer, gql } = require('apollo-server');

// The GraphQL schema
const typeDefs = gql`
  type Query {
    "A simple type for getting started!"
    hello(name :String!): String
  }
`;

// A map of functions which return data for the schema.
const resolvers = {
  Query: {
    hello: (parent, {name}, context, info) => {
        console.log("parent : ", parent);
        console.log("name : ", name);
        console.log("context : ", context);
        console.log("info : ", info);
        return `world ${name}`
    }
  },
};

const server = new ApolloServer({
  typeDefs,
  resolvers,
});

server.listen().then(({ url }) => {
  console.log(`🚀 Server ready at ${url}`);
});