import Round2uBatch2364Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2364G144 : Budget r2364Packed 2364 r2364Den 2304 16 1 := by decide +kernel
private theorem r2364G145 : Budget r2364Packed 2364 r2364Den 2320 16 1 := by decide +kernel
private theorem r2364G146 : Budget r2364Packed 2364 r2364Den 2336 16 1 := by decide +kernel
private theorem r2364G147 : Budget r2364Packed 2364 r2364Den 2352 16 9 := by decide +kernel
private theorem r2364G148 : Budget r2364Packed 2364 r2364Den 2368 16 15 := by decide +kernel
private theorem r2364G149 : Budget r2364Packed 2364 r2364Den 2384 16 9 := by decide +kernel
private theorem r2364G150 : Budget r2364Packed 2364 r2364Den 2400 16 6 := by decide +kernel
private theorem r2364G151 : Budget r2364Packed 2364 r2364Den 2416 16 6 := by decide +kernel
private theorem r2364G152 : Budget r2364Packed 2364 r2364Den 2432 16 3 := by decide +kernel
private theorem r2364G153 : Budget r2364Packed 2364 r2364Den 2448 16 2 := by decide +kernel
private theorem r2364G154 : Budget r2364Packed 2364 r2364Den 2464 16 4 := by decide +kernel
private theorem r2364G155 : Budget r2364Packed 2364 r2364Den 2480 16 3 := by decide +kernel
private theorem r2364G156 : Budget r2364Packed 2364 r2364Den 2496 16 4 := by decide +kernel
private theorem r2364G157 : Budget r2364Packed 2364 r2364Den 2512 16 4 := by decide +kernel
private theorem r2364G158 : Budget r2364Packed 2364 r2364Den 2528 16 3 := by decide +kernel
private theorem r2364G159 : Budget r2364Packed 2364 r2364Den 2544 16 8 := by decide +kernel
private theorem r2364G160 : Budget r2364Packed 2364 r2364Den 2560 16 6 := by decide +kernel
private theorem r2364G161 : Budget r2364Packed 2364 r2364Den 2576 16 9 := by decide +kernel
private theorem r2364G162 : Budget r2364Packed 2364 r2364Den 2592 16 10 := by decide +kernel
private theorem r2364G163 : Budget r2364Packed 2364 r2364Den 2608 16 14 := by decide +kernel
private theorem r2364G164 : Budget r2364Packed 2364 r2364Den 2624 16 16 := by decide +kernel
private theorem r2364G165 : Budget r2364Packed 2364 r2364Den 2640 16 29 := by decide +kernel
private theorem r2364G166 : Budget r2364Packed 2364 r2364Den 2656 16 17 := by decide +kernel
private theorem r2364G167 : Budget r2364Packed 2364 r2364Den 2672 16 24 := by decide +kernel
private theorem r2364G168 : Budget r2364Packed 2364 r2364Den 2688 16 1 := by decide +kernel
private theorem r2364G169 : Budget r2364Packed 2364 r2364Den 2704 4 0 := by decide +kernel
private theorem r2364S2304N32 : Budget r2364Packed 2364 r2364Den 2304 32 2 := @join r2364Packed 2364 r2364Den 2304 16 16 1 1 r2364G144 r2364G145
private theorem r2364S2336N32 : Budget r2364Packed 2364 r2364Den 2336 32 10 := @join r2364Packed 2364 r2364Den 2336 16 16 1 9 r2364G146 r2364G147
private theorem r2364S2368N32 : Budget r2364Packed 2364 r2364Den 2368 32 24 := @join r2364Packed 2364 r2364Den 2368 16 16 15 9 r2364G148 r2364G149
private theorem r2364S2400N32 : Budget r2364Packed 2364 r2364Den 2400 32 12 := @join r2364Packed 2364 r2364Den 2400 16 16 6 6 r2364G150 r2364G151
private theorem r2364S2432N32 : Budget r2364Packed 2364 r2364Den 2432 32 5 := @join r2364Packed 2364 r2364Den 2432 16 16 3 2 r2364G152 r2364G153
private theorem r2364S2464N32 : Budget r2364Packed 2364 r2364Den 2464 32 7 := @join r2364Packed 2364 r2364Den 2464 16 16 4 3 r2364G154 r2364G155
private theorem r2364S2496N32 : Budget r2364Packed 2364 r2364Den 2496 32 8 := @join r2364Packed 2364 r2364Den 2496 16 16 4 4 r2364G156 r2364G157
private theorem r2364S2528N32 : Budget r2364Packed 2364 r2364Den 2528 32 11 := @join r2364Packed 2364 r2364Den 2528 16 16 3 8 r2364G158 r2364G159
private theorem r2364S2560N32 : Budget r2364Packed 2364 r2364Den 2560 32 15 := @join r2364Packed 2364 r2364Den 2560 16 16 6 9 r2364G160 r2364G161
private theorem r2364S2592N32 : Budget r2364Packed 2364 r2364Den 2592 32 24 := @join r2364Packed 2364 r2364Den 2592 16 16 10 14 r2364G162 r2364G163
private theorem r2364S2624N32 : Budget r2364Packed 2364 r2364Den 2624 32 45 := @join r2364Packed 2364 r2364Den 2624 16 16 16 29 r2364G164 r2364G165
private theorem r2364S2656N32 : Budget r2364Packed 2364 r2364Den 2656 32 41 := @join r2364Packed 2364 r2364Den 2656 16 16 17 24 r2364G166 r2364G167
private theorem r2364S2688N20 : Budget r2364Packed 2364 r2364Den 2688 20 1 := @join r2364Packed 2364 r2364Den 2688 16 4 1 0 r2364G168 r2364G169
private theorem r2364S2304N64 : Budget r2364Packed 2364 r2364Den 2304 64 12 := @join r2364Packed 2364 r2364Den 2304 32 32 2 10 r2364S2304N32 r2364S2336N32
private theorem r2364S2368N64 : Budget r2364Packed 2364 r2364Den 2368 64 36 := @join r2364Packed 2364 r2364Den 2368 32 32 24 12 r2364S2368N32 r2364S2400N32
private theorem r2364S2432N64 : Budget r2364Packed 2364 r2364Den 2432 64 12 := @join r2364Packed 2364 r2364Den 2432 32 32 5 7 r2364S2432N32 r2364S2464N32
private theorem r2364S2496N64 : Budget r2364Packed 2364 r2364Den 2496 64 19 := @join r2364Packed 2364 r2364Den 2496 32 32 8 11 r2364S2496N32 r2364S2528N32
private theorem r2364S2560N64 : Budget r2364Packed 2364 r2364Den 2560 64 39 := @join r2364Packed 2364 r2364Den 2560 32 32 15 24 r2364S2560N32 r2364S2592N32
private theorem r2364S2624N64 : Budget r2364Packed 2364 r2364Den 2624 64 86 := @join r2364Packed 2364 r2364Den 2624 32 32 45 41 r2364S2624N32 r2364S2656N32
private theorem r2364S2304N128 : Budget r2364Packed 2364 r2364Den 2304 128 48 := @join r2364Packed 2364 r2364Den 2304 64 64 12 36 r2364S2304N64 r2364S2368N64
private theorem r2364S2432N128 : Budget r2364Packed 2364 r2364Den 2432 128 31 := @join r2364Packed 2364 r2364Den 2432 64 64 12 19 r2364S2432N64 r2364S2496N64
private theorem r2364S2560N128 : Budget r2364Packed 2364 r2364Den 2560 128 125 := @join r2364Packed 2364 r2364Den 2560 64 64 39 86 r2364S2560N64 r2364S2624N64
private theorem r2364S2304N256 : Budget r2364Packed 2364 r2364Den 2304 256 79 := @join r2364Packed 2364 r2364Den 2304 128 128 48 31 r2364S2304N128 r2364S2432N128
private theorem r2364S2560N148 : Budget r2364Packed 2364 r2364Den 2560 148 126 := @join r2364Packed 2364 r2364Den 2560 128 20 125 1 r2364S2560N128 r2364S2688N20
private theorem r2364S2304N404 : Budget r2364Packed 2364 r2364Den 2304 404 205 := @join r2364Packed 2364 r2364Den 2304 256 148 79 126 r2364S2304N256 r2364S2560N148
theorem r2364Part3 : Budget r2364Packed 2364 r2364Den 2304 404 205 := r2364S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
