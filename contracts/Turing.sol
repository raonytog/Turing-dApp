//SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.9;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract Turing is ERC20 {
    address public owner;
    bool public voting = true;

    uint256 public constant MIN_VOTE = 0.1 ether;
    uint256 public constant MAX_VOTE = 2 ether;
    uint256 public constant VOTE_REWARD = 0.1 ether;

    mapping(string => address) public users;
    mapping(address => string) public codinomeOf;
    mapping(string => uint) public userVotedNtimes;
    mapping(string => mapping(string => bool)) public hasVote;

    string[] private _codinomes;
    mapping(string => bool) private _codinomeRegistered;

    constructor() ERC20("Turing", "TUR") {
        owner = msg.sender;
        
        _setUser("roberta",          0x502542668aF09fa7aea52174b9965A7799343Df7);
        _setUser("paulosergio",      0x37d481f974E685af5A1F228b7A2B99B9C9f2B7cf);
        _setUser("rodolfocontracts", 0x5DF398Ef6858187aDE9b9bF4D81591B4fa39e9c2);
        _setUser("phquedevez",       0x9cc7e7e6684841C24e752B776A577bE542F9a5e5);
        _setUser("jvsoares",         0xd84001fA288B4AF31A4E97033c990da1a81f7A93);
        _setUser("conradosantos",    0xb301F43f71036B083E7f5D7393F04C75c55B203a);
        _setUser("ray",              0x7525974A686ae221D505870F938A204420C830E1);
        _setUser("gabrielzuany",     0x2cCc803D70694c743E28c111C256155f1b6E9848);
        _setUser("gnoliveira",       0x37967B719e2f2c502786630e05715f64bb316291);
        _setUser("rcarvalho",        0x8F6ed1246778124a4AeC526f57e198A587B3b6db);
        _setUser("milena",           0x594a13Bf356dE3fDFA7b183e7dF6e0e0c4A88aCa);
        _setUser("thaisbrandao",     0x5a6A2d497400d4c4d10c57ff891F4b2353fa13a6);
        _setUser("marinabragatto",   0xDCb6bCf88360B77c717B2f01b2fB4aEBf4003447);
        _setUser("aarodrigues",      0x36f4Fe8aB652e07D7ef3aB3a0090e6DA7747ebaA);
        _setUser("vspassamani",      0x1331eB43b169327db46f87Cb67A22D0a4a0a6ce7);
        _setUser("ansouza",          0xBC1658FF7f09c44624a890F3e544A14aB425B3E0);
        _setUser("rsaltoe",          0x87Cf0E10e79b06523Ae731De2E4F047E76411335);
        _setUser("alinemanhaes",     0xaE722bF34670d7eCa4248BCa18660BbCeb3F665A);
        _setUser("malu",             0x33B1f361A797a2Fb7651213e47dFa8179914a224);
        _setUser("barbara",          0xAC68ce90aC57Ea3347e0ff013521B9eF91094418);
        _setUser("raphael",          0xB9Eff82710e782a5cfd685176E9026828cFb0Bba);
        _setUser("joaoloss",         0x5d31Dac7AB032374aD2DC57E9FB405c65CF954aC);
        _setUser("arthurtosi",       0x0fCE0d45f03E65549CB25B7b81432Dd42c2537df);
        _setUser("mzmurad",          0x9FDf0B126D0AdF7d177AC9Bc818A89ab85eeB36a);
        _setUser("dosbrocco",        0x71678Ce4f9Ca92F74f1a629f9387BE0ca9F133ed);
        _setUser("aquario",          0xCdA62843baE97e469C5bE821244421d7f43524E1);
        _setUser("gabrielsenadc",    0x73Cd38ADC585785E05B6869aB3929e40B649DF11);
        _setUser("yurimutz",         0xE7dba95Cf0460310de0c5b204b9D9ac8Af2872bd);
        _setUser("rafaelmatos",      0xb8EB4486b49Af8398fC6441C5CC4655Cd500ceDC);
        _setUser("ngfreitas",        0x22aD7A0678ff1528eD936fA722470bd21982F6De);
        _setUser("ricardomodenese",  0xFdD3A70A6D634f8f003Ad3B1Fe0DC84163ec6F57);
        _setUser("kaioporemlevanto", 0x147E9Ec0fa3749850FE87fD3BeFE374eA1eF4730);
        _setUser("emperim",          0x1AF864eA1EB8bE674a8D6b0D0863303d252e37F3);
        _setUser("pars",             0x031C2c8F31d7ECFF213581bF70cB208a05766F6a);
        _setUser("gbsarti",          0x6CF293142Ee01Abd5F647Ad17369c5b891D68db8);
        _setUser("jcquadros",        0xe050AF79F810fcC80cE2333E43Bd2987d7A1A51D);
        _setUser("aurea",            0x328758B1644D8c5938Ed121427bc12065Cc7BE68);
        _setUser("phbravim",         0xCDa4cfBb7e21F7489154EE22a93288b7BEd35350);
        _setUser("arthurmaciel",     0x4A5aC3b1Cb0DfBd8589A7167CbdF8e8425c88537);
    }

    modifier permisionManager() {
        require(msg.sender == owner || msg.sender == users["roberta"], "Only owner or professora");
        _;
    }

    function getCodinomes() external view returns (string[] memory) {
        return _codinomes;
    }

    function _setUser(string memory codinome, address addr) internal {
        address old = users[codinome];
        if (old != address(0)) delete codinomeOf[old];
        if (!_codinomeRegistered[codinome]) {
            _codinomeRegistered[codinome] = true;
            _codinomes.push(codinome);
        }
        users[codinome] = addr;
        codinomeOf[addr] = codinome;
    }

    function updateUser(string memory codinome, address user_addr) public permisionManager {
        require(bytes(codinome).length > 0, "Codinome should not be empty");
        _setUser(codinome, user_addr);
    }

    function votingOn() public permisionManager { voting = true; }
    function votingOff() public permisionManager { voting = false; }

    function issueToken(string memory codinome, uint qtde_de_Turings) public permisionManager {
        require(users[codinome] != address(0), "Codinome not authorized");
        require(qtde_de_Turings > 0, "Quantity should be bigger than 0");
        _mint(users[codinome], qtde_de_Turings * 10 ** decimals());
    }

    function vote(string memory codinome, uint256 qtde_de_Turings) public {
        require(voting, "Voting should be active");
        string memory voter = codinomeOf[msg.sender];
        require(bytes(voter).length > 0, "Caller is not authorized");
        require(users[codinome] != address(0), "Target codinome does not exist");
        require(users[codinome] != msg.sender, "You can not vote for yourself");
        require(qtde_de_Turings >= MIN_VOTE && qtde_de_Turings <= MAX_VOTE, "Quantity must be between 0.1 and 2 tokens");
        require(!hasVote[voter][codinome], "Already voted for this codinome");

        hasVote[voter][codinome] = true;
        userVotedNtimes[voter] += 1;

        _mint(users[codinome], qtde_de_Turings);
        _mint(msg.sender, VOTE_REWARD);
    }
}