import Round2uBatch2678Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2678G144 : Budget r2678Packed 2678 r2678Den 2304 16 1 := by decide +kernel
private theorem r2678G145 : Budget r2678Packed 2678 r2678Den 2320 16 1 := by decide +kernel
private theorem r2678G146 : Budget r2678Packed 2678 r2678Den 2336 16 1 := by decide +kernel
private theorem r2678G147 : Budget r2678Packed 2678 r2678Den 2352 16 1 := by decide +kernel
private theorem r2678G148 : Budget r2678Packed 2678 r2678Den 2368 16 1 := by decide +kernel
private theorem r2678G149 : Budget r2678Packed 2678 r2678Den 2384 16 80 := by decide +kernel
private theorem r2678G150 : Budget r2678Packed 2678 r2678Den 2400 16 98 := by decide +kernel
private theorem r2678G151 : Budget r2678Packed 2678 r2678Den 2416 16 57 := by decide +kernel
private theorem r2678G152 : Budget r2678Packed 2678 r2678Den 2432 16 58 := by decide +kernel
private theorem r2678G153 : Budget r2678Packed 2678 r2678Den 2448 16 45 := by decide +kernel
private theorem r2678G154 : Budget r2678Packed 2678 r2678Den 2464 16 48 := by decide +kernel
private theorem r2678G155 : Budget r2678Packed 2678 r2678Den 2480 16 21 := by decide +kernel
private theorem r2678G156 : Budget r2678Packed 2678 r2678Den 2496 16 20 := by decide +kernel
private theorem r2678G157 : Budget r2678Packed 2678 r2678Den 2512 16 59 := by decide +kernel
private theorem r2678G158 : Budget r2678Packed 2678 r2678Den 2528 16 45 := by decide +kernel
private theorem r2678G159 : Budget r2678Packed 2678 r2678Den 2544 16 66 := by decide +kernel
private theorem r2678G160 : Budget r2678Packed 2678 r2678Den 2560 16 104 := by decide +kernel
private theorem r2678G161 : Budget r2678Packed 2678 r2678Den 2576 16 98 := by decide +kernel
private theorem r2678G162 : Budget r2678Packed 2678 r2678Den 2592 16 74 := by decide +kernel
private theorem r2678G163 : Budget r2678Packed 2678 r2678Den 2608 16 182 := by decide +kernel
private theorem r2678G164 : Budget r2678Packed 2678 r2678Den 2624 16 300 := by decide +kernel
private theorem r2678G165 : Budget r2678Packed 2678 r2678Den 2640 16 319 := by decide +kernel
private theorem r2678G166 : Budget r2678Packed 2678 r2678Den 2656 16 383 := by decide +kernel
private theorem r2678G167 : Budget r2678Packed 2678 r2678Den 2672 16 205 := by decide +kernel
private theorem r2678G168 : Budget r2678Packed 2678 r2678Den 2688 16 8 := by decide +kernel
private theorem r2678G169 : Budget r2678Packed 2678 r2678Den 2704 4 0 := by decide +kernel
private theorem r2678S2304N32 : Budget r2678Packed 2678 r2678Den 2304 32 2 := @join r2678Packed 2678 r2678Den 2304 16 16 1 1 r2678G144 r2678G145
private theorem r2678S2336N32 : Budget r2678Packed 2678 r2678Den 2336 32 2 := @join r2678Packed 2678 r2678Den 2336 16 16 1 1 r2678G146 r2678G147
private theorem r2678S2368N32 : Budget r2678Packed 2678 r2678Den 2368 32 81 := @join r2678Packed 2678 r2678Den 2368 16 16 1 80 r2678G148 r2678G149
private theorem r2678S2400N32 : Budget r2678Packed 2678 r2678Den 2400 32 155 := @join r2678Packed 2678 r2678Den 2400 16 16 98 57 r2678G150 r2678G151
private theorem r2678S2432N32 : Budget r2678Packed 2678 r2678Den 2432 32 103 := @join r2678Packed 2678 r2678Den 2432 16 16 58 45 r2678G152 r2678G153
private theorem r2678S2464N32 : Budget r2678Packed 2678 r2678Den 2464 32 69 := @join r2678Packed 2678 r2678Den 2464 16 16 48 21 r2678G154 r2678G155
private theorem r2678S2496N32 : Budget r2678Packed 2678 r2678Den 2496 32 79 := @join r2678Packed 2678 r2678Den 2496 16 16 20 59 r2678G156 r2678G157
private theorem r2678S2528N32 : Budget r2678Packed 2678 r2678Den 2528 32 111 := @join r2678Packed 2678 r2678Den 2528 16 16 45 66 r2678G158 r2678G159
private theorem r2678S2560N32 : Budget r2678Packed 2678 r2678Den 2560 32 202 := @join r2678Packed 2678 r2678Den 2560 16 16 104 98 r2678G160 r2678G161
private theorem r2678S2592N32 : Budget r2678Packed 2678 r2678Den 2592 32 256 := @join r2678Packed 2678 r2678Den 2592 16 16 74 182 r2678G162 r2678G163
private theorem r2678S2624N32 : Budget r2678Packed 2678 r2678Den 2624 32 619 := @join r2678Packed 2678 r2678Den 2624 16 16 300 319 r2678G164 r2678G165
private theorem r2678S2656N32 : Budget r2678Packed 2678 r2678Den 2656 32 588 := @join r2678Packed 2678 r2678Den 2656 16 16 383 205 r2678G166 r2678G167
private theorem r2678S2688N20 : Budget r2678Packed 2678 r2678Den 2688 20 8 := @join r2678Packed 2678 r2678Den 2688 16 4 8 0 r2678G168 r2678G169
private theorem r2678S2304N64 : Budget r2678Packed 2678 r2678Den 2304 64 4 := @join r2678Packed 2678 r2678Den 2304 32 32 2 2 r2678S2304N32 r2678S2336N32
private theorem r2678S2368N64 : Budget r2678Packed 2678 r2678Den 2368 64 236 := @join r2678Packed 2678 r2678Den 2368 32 32 81 155 r2678S2368N32 r2678S2400N32
private theorem r2678S2432N64 : Budget r2678Packed 2678 r2678Den 2432 64 172 := @join r2678Packed 2678 r2678Den 2432 32 32 103 69 r2678S2432N32 r2678S2464N32
private theorem r2678S2496N64 : Budget r2678Packed 2678 r2678Den 2496 64 190 := @join r2678Packed 2678 r2678Den 2496 32 32 79 111 r2678S2496N32 r2678S2528N32
private theorem r2678S2560N64 : Budget r2678Packed 2678 r2678Den 2560 64 458 := @join r2678Packed 2678 r2678Den 2560 32 32 202 256 r2678S2560N32 r2678S2592N32
private theorem r2678S2624N64 : Budget r2678Packed 2678 r2678Den 2624 64 1207 := @join r2678Packed 2678 r2678Den 2624 32 32 619 588 r2678S2624N32 r2678S2656N32
private theorem r2678S2304N128 : Budget r2678Packed 2678 r2678Den 2304 128 240 := @join r2678Packed 2678 r2678Den 2304 64 64 4 236 r2678S2304N64 r2678S2368N64
private theorem r2678S2432N128 : Budget r2678Packed 2678 r2678Den 2432 128 362 := @join r2678Packed 2678 r2678Den 2432 64 64 172 190 r2678S2432N64 r2678S2496N64
private theorem r2678S2560N128 : Budget r2678Packed 2678 r2678Den 2560 128 1665 := @join r2678Packed 2678 r2678Den 2560 64 64 458 1207 r2678S2560N64 r2678S2624N64
private theorem r2678S2304N256 : Budget r2678Packed 2678 r2678Den 2304 256 602 := @join r2678Packed 2678 r2678Den 2304 128 128 240 362 r2678S2304N128 r2678S2432N128
private theorem r2678S2560N148 : Budget r2678Packed 2678 r2678Den 2560 148 1673 := @join r2678Packed 2678 r2678Den 2560 128 20 1665 8 r2678S2560N128 r2678S2688N20
private theorem r2678S2304N404 : Budget r2678Packed 2678 r2678Den 2304 404 2275 := @join r2678Packed 2678 r2678Den 2304 256 148 602 1673 r2678S2304N256 r2678S2560N148
theorem r2678Part3 : Budget r2678Packed 2678 r2678Den 2304 404 2275 := r2678S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
