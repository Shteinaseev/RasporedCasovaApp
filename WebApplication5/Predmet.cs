using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace WebApplication5
{
    public class Predmet
    {
        public string Dan { get; set; }
        public string RedniBroj { get; set; }
        public string NazivPredmeta { get; set; }

        public Predmet(string line) {
            string[] podaci = line.Split('|');
            if (podaci.Length >= 3) {
                Dan = podaci[0];
                RedniBroj = podaci[1];
                NazivPredmeta = podaci[2];
            } else {
                throw new ArgumentException("Invalid line format. Expected format: 'Dan|RedniBroj|NazivPredmeta'");
            }
        }
    }
}