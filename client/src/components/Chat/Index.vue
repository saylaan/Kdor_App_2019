<template>
    <div>
        <chat-window></chat-window>
        <chat-message></chat-message>
        <!-- <h1 v-if="currentChamber"> {{currentChamber}} </h1>
        <h1 v-else> Chat </h1>
        <v-card>
            <form action="" @submit.prevent>
                <v-select 
                    v-bind:items="activeChambers" 
                    label="Choisissez une chambre" 
                    @change="chooseNewChamber()" 
                    v-model="chosenChamber" >
                </v-select>
                <v-text-field
                    v-model="newChamber" 
                    full-width 
                    label="Create a new chamber" 
                    outlined
                    @keyup.enter="makeNewChamber()"
                >
                </v-text-field>
                <v-btn
                    color="rgb(25,118,210)"
                    class="m-6"
                    large
                    right
                    rounder="true"
                    type="submit"
                    @click="makeNewChamber()"
                >
                New Chan
                </v-btn>
            </form>
        </v-card>
        <div v-for="message in loadedMessages" v-bind:key="message.id" >
            <v-card 
                elevation="0"
                max-width="true"
            >
                <v-list-item three-line> 
                    <v-list-item-content>
                        <v-list-item-title class="overline mb-4">
                            {{ message.username }}
                        </v-list-item-title>
                        <p>{{ message.message }}</p>
                        <v-list-item-subtitle>
                            Publié le: {{ message.date }}
                        </v-list-item-subtitle>
                    </v-list-item-content>    
                </v-list-item> 
            </v-card>
        </div>
        <v-footer 
            class="d-flex"
            elevation="0"
            color="blue"
        >
            <form action="" id="chatMessage" @submit.prevent >
                <v-text-field 
                    v-model="message" 
                    full-width
                    label="Message" 
                    outlined
                    @keyup.enter="sendMessage()"
                ></v-text-field>
                <v-btn
                    color="rgb(25,118,210)"
                    class="m-6"
                    large
                    right
                    rounder="true"
                    type="submit"
                    @click="sendMessage()"
                > send </v-btn>
            </form>
        </v-footer> -->
    </div>
</template>

<script>
import chatMessage from './Message.vue'
import chatService from '../../services/ApiAxios/Chat/ChatService.js'
import ChatWindow from './ChatWindow/ChatWindow/ChatWindow.vue'
import chatChamberService from '../../services/ApiAxios/ChatChamber/ChatChamberService.js'
import { mapState } from "vuex";
import io from 'socket.io-client';

export default {
    components: {
        chatMessage: chatMessage,
        ChatWindow: ChatWindow
    },
    data() {
        return {
            newChamber: "",
            chosenChamber: "",
            currentChamber: "",
            chambers: [],
            message: "",
            loadedMessages: null
        }
    },
    mounted() {
        // this.getMessages(this.currentChamber)
        // this.getChambers()
    },
    computed: {
        ...mapState['user'],
        activeChambers() {
            if (this.chambers) { 
                return this.chambers.map((chamber) => { 
                    return {
                        text: chamber.chamber,
                        value: chamber.id
                    }
                })
            }
            return null
        }
    },
    methods: {
        sendMessage() {
            if (this.message !== "") {
                chatService.post({
                    username: this.$store.state.user.username,
                date: Date.now(),
                message: this.message,
                chamber: this.currentChamber
            })
            this.message = ""
            }
        },
        getMessages(chamber) {
            return chatService.index(chamber).then(({data}) => {
                this.loadedMessages = data
            })
        },
        getChambers() {
            return chatChamberService.index().then(({data}) => {
                this.chambers = data
            })
        },
        makeNewChamber() {
            return chatChamberService.post({
                chamber: this.newChamber
            })
        },
        chooseNewChamber() {
            console.log("plop")
            this.defineCurrentChamber(this.chosenChamber)
            this.getMessages(this.chosenChamber)
        },
        defineCurrentChamber(chamber) {
            this.currentChamber = chamber
        }
    }
}
</script>