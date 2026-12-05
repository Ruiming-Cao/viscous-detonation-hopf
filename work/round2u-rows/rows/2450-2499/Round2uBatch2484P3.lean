import Round2uBatch2484Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2484G144 : Budget r2484Packed 2484 r2484Den 2304 16 1 := by decide +kernel
private theorem r2484G145 : Budget r2484Packed 2484 r2484Den 2320 16 1 := by decide +kernel
private theorem r2484G146 : Budget r2484Packed 2484 r2484Den 2336 16 1 := by decide +kernel
private theorem r2484G147 : Budget r2484Packed 2484 r2484Den 2352 16 1 := by decide +kernel
private theorem r2484G148 : Budget r2484Packed 2484 r2484Den 2368 16 1 := by decide +kernel
private theorem r2484G149 : Budget r2484Packed 2484 r2484Den 2384 16 51 := by decide +kernel
private theorem r2484G150 : Budget r2484Packed 2484 r2484Den 2400 16 34 := by decide +kernel
private theorem r2484G151 : Budget r2484Packed 2484 r2484Den 2416 16 27 := by decide +kernel
private theorem r2484G152 : Budget r2484Packed 2484 r2484Den 2432 16 28 := by decide +kernel
private theorem r2484G153 : Budget r2484Packed 2484 r2484Den 2448 16 23 := by decide +kernel
private theorem r2484G154 : Budget r2484Packed 2484 r2484Den 2464 16 15 := by decide +kernel
private theorem r2484G155 : Budget r2484Packed 2484 r2484Den 2480 16 24 := by decide +kernel
private theorem r2484G156 : Budget r2484Packed 2484 r2484Den 2496 16 13 := by decide +kernel
private theorem r2484G157 : Budget r2484Packed 2484 r2484Den 2512 16 24 := by decide +kernel
private theorem r2484G158 : Budget r2484Packed 2484 r2484Den 2528 16 33 := by decide +kernel
private theorem r2484G159 : Budget r2484Packed 2484 r2484Den 2544 16 46 := by decide +kernel
private theorem r2484G160 : Budget r2484Packed 2484 r2484Den 2560 16 48 := by decide +kernel
private theorem r2484G161 : Budget r2484Packed 2484 r2484Den 2576 16 41 := by decide +kernel
private theorem r2484G162 : Budget r2484Packed 2484 r2484Den 2592 16 55 := by decide +kernel
private theorem r2484G163 : Budget r2484Packed 2484 r2484Den 2608 16 67 := by decide +kernel
private theorem r2484G164 : Budget r2484Packed 2484 r2484Den 2624 16 69 := by decide +kernel
private theorem r2484G165 : Budget r2484Packed 2484 r2484Den 2640 16 113 := by decide +kernel
private theorem r2484G166 : Budget r2484Packed 2484 r2484Den 2656 16 115 := by decide +kernel
private theorem r2484G167 : Budget r2484Packed 2484 r2484Den 2672 16 145 := by decide +kernel
private theorem r2484G168 : Budget r2484Packed 2484 r2484Den 2688 16 4 := by decide +kernel
private theorem r2484G169 : Budget r2484Packed 2484 r2484Den 2704 4 0 := by decide +kernel
private theorem r2484S2304N32 : Budget r2484Packed 2484 r2484Den 2304 32 2 := @join r2484Packed 2484 r2484Den 2304 16 16 1 1 r2484G144 r2484G145
private theorem r2484S2336N32 : Budget r2484Packed 2484 r2484Den 2336 32 2 := @join r2484Packed 2484 r2484Den 2336 16 16 1 1 r2484G146 r2484G147
private theorem r2484S2368N32 : Budget r2484Packed 2484 r2484Den 2368 32 52 := @join r2484Packed 2484 r2484Den 2368 16 16 1 51 r2484G148 r2484G149
private theorem r2484S2400N32 : Budget r2484Packed 2484 r2484Den 2400 32 61 := @join r2484Packed 2484 r2484Den 2400 16 16 34 27 r2484G150 r2484G151
private theorem r2484S2432N32 : Budget r2484Packed 2484 r2484Den 2432 32 51 := @join r2484Packed 2484 r2484Den 2432 16 16 28 23 r2484G152 r2484G153
private theorem r2484S2464N32 : Budget r2484Packed 2484 r2484Den 2464 32 39 := @join r2484Packed 2484 r2484Den 2464 16 16 15 24 r2484G154 r2484G155
private theorem r2484S2496N32 : Budget r2484Packed 2484 r2484Den 2496 32 37 := @join r2484Packed 2484 r2484Den 2496 16 16 13 24 r2484G156 r2484G157
private theorem r2484S2528N32 : Budget r2484Packed 2484 r2484Den 2528 32 79 := @join r2484Packed 2484 r2484Den 2528 16 16 33 46 r2484G158 r2484G159
private theorem r2484S2560N32 : Budget r2484Packed 2484 r2484Den 2560 32 89 := @join r2484Packed 2484 r2484Den 2560 16 16 48 41 r2484G160 r2484G161
private theorem r2484S2592N32 : Budget r2484Packed 2484 r2484Den 2592 32 122 := @join r2484Packed 2484 r2484Den 2592 16 16 55 67 r2484G162 r2484G163
private theorem r2484S2624N32 : Budget r2484Packed 2484 r2484Den 2624 32 182 := @join r2484Packed 2484 r2484Den 2624 16 16 69 113 r2484G164 r2484G165
private theorem r2484S2656N32 : Budget r2484Packed 2484 r2484Den 2656 32 260 := @join r2484Packed 2484 r2484Den 2656 16 16 115 145 r2484G166 r2484G167
private theorem r2484S2688N20 : Budget r2484Packed 2484 r2484Den 2688 20 4 := @join r2484Packed 2484 r2484Den 2688 16 4 4 0 r2484G168 r2484G169
private theorem r2484S2304N64 : Budget r2484Packed 2484 r2484Den 2304 64 4 := @join r2484Packed 2484 r2484Den 2304 32 32 2 2 r2484S2304N32 r2484S2336N32
private theorem r2484S2368N64 : Budget r2484Packed 2484 r2484Den 2368 64 113 := @join r2484Packed 2484 r2484Den 2368 32 32 52 61 r2484S2368N32 r2484S2400N32
private theorem r2484S2432N64 : Budget r2484Packed 2484 r2484Den 2432 64 90 := @join r2484Packed 2484 r2484Den 2432 32 32 51 39 r2484S2432N32 r2484S2464N32
private theorem r2484S2496N64 : Budget r2484Packed 2484 r2484Den 2496 64 116 := @join r2484Packed 2484 r2484Den 2496 32 32 37 79 r2484S2496N32 r2484S2528N32
private theorem r2484S2560N64 : Budget r2484Packed 2484 r2484Den 2560 64 211 := @join r2484Packed 2484 r2484Den 2560 32 32 89 122 r2484S2560N32 r2484S2592N32
private theorem r2484S2624N64 : Budget r2484Packed 2484 r2484Den 2624 64 442 := @join r2484Packed 2484 r2484Den 2624 32 32 182 260 r2484S2624N32 r2484S2656N32
private theorem r2484S2304N128 : Budget r2484Packed 2484 r2484Den 2304 128 117 := @join r2484Packed 2484 r2484Den 2304 64 64 4 113 r2484S2304N64 r2484S2368N64
private theorem r2484S2432N128 : Budget r2484Packed 2484 r2484Den 2432 128 206 := @join r2484Packed 2484 r2484Den 2432 64 64 90 116 r2484S2432N64 r2484S2496N64
private theorem r2484S2560N128 : Budget r2484Packed 2484 r2484Den 2560 128 653 := @join r2484Packed 2484 r2484Den 2560 64 64 211 442 r2484S2560N64 r2484S2624N64
private theorem r2484S2304N256 : Budget r2484Packed 2484 r2484Den 2304 256 323 := @join r2484Packed 2484 r2484Den 2304 128 128 117 206 r2484S2304N128 r2484S2432N128
private theorem r2484S2560N148 : Budget r2484Packed 2484 r2484Den 2560 148 657 := @join r2484Packed 2484 r2484Den 2560 128 20 653 4 r2484S2560N128 r2484S2688N20
private theorem r2484S2304N404 : Budget r2484Packed 2484 r2484Den 2304 404 980 := @join r2484Packed 2484 r2484Den 2304 256 148 323 657 r2484S2304N256 r2484S2560N148
theorem r2484Part3 : Budget r2484Packed 2484 r2484Den 2304 404 980 := r2484S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
